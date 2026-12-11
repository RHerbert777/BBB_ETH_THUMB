#!/usr/bin/env python3
"""Verifica o ELF32 ARM sem depender de pyelftools nem de pacotes externos."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import struct
import sys


class VerificationError(Exception):
    pass


def verify(path):
    data = Path(path).read_bytes()
    if len(data) < 52 or data[:7] != b'\x7fELF\x01\x01\x01':
        raise VerificationError('Esperava um ELF32 little-endian, nao um binario app.')
    header = struct.unpack_from('<16sHHIIIIIHHHHHH', data)
    if header[1] != 2 or header[2] != 40:
        raise VerificationError('Esperava um executavel ELF ARM (ET_EXEC/EM_ARM).')
    entry, offset, width, count, names_index = header[4], header[6], header[11], header[12], header[13]
    if width != 40 or not count or names_index >= count or offset + count * width > len(data):
        raise VerificationError('Tabela de secoes ausente, estendida ou invalida.')
    sections = [struct.unpack_from('<IIIIIIIIII', data, offset + i * width) for i in range(count)]

    def section_bytes(section):
        begin, size = section[4], section[5]
        if begin + size > len(data):
            raise VerificationError('Secao fora do arquivo ELF.')
        return data[begin:begin + size]

    def string(table, index):
        if index >= len(table):
            raise VerificationError('Indice invalido na tabela de strings.')
        end = table.find(b'\0', index)
        if end < 0:
            raise VerificationError('String ELF sem terminador.')
        return table[index:end].decode('utf-8', errors='replace')

    section_names = section_bytes(sections[names_index])
    symbols = []
    for section in sections:
        if section[1] != 2:  # SHT_SYMTAB; nao aceitar ELF com simbolos removidos.
            continue
        if section[9] != 16 or section[6] >= count or section[5] % 16:
            raise VerificationError('Tabela de simbolos invalida.')
        table = section_bytes(sections[section[6]])
        raw = section_bytes(section)
        for index in range(0, len(raw), 16):
            name, value, size, info, other, section_index = struct.unpack_from('<IIIBBH', raw, index)
            symbols.append({'name': string(table, name), 'value': value, 'size': size,
                            'type': info & 15, 'bind': info >> 4, 'section': section_index})
    if not symbols:
        raise VerificationError('ELF sem tabela de simbolos. Nao use strip antes da verificacao.')
    undefined = [s['name'] for s in symbols if s['section'] == 0 and s['name'] and s['bind'] in (1, 2)]
    if undefined:
        raise VerificationError('Simbolos indefinidos: ' + ', '.join(undefined[:12]))
    by_name = {s['name']: s for s in symbols if s['name']}
    required = ['_start', 'main', 'eth_init', 'read_reg', 'fault_report', 'minimal_vectors',
                'data_abort', 'prefetch_abort', 'undefined_exception', 'unexpected_exception']
    for name in required:
        if name not in by_name:
            raise VerificationError('Falta simbolo exigido por este perfil BBB: ' + name)
    if entry != 0x80000001 or by_name['_start']['value'] != entry:
        raise VerificationError('A entrada deve ser Thumb em 0x80000001, com codigo em 0x80000000.')

    executable = [i for i, s in enumerate(sections) if s[2] & 6 == 6 and s[5]]
    regions = []
    thumb_functions = []
    for section_index in executable:
        section = sections[section_index]
        name = string(section_names, section[0])
        mappings = []
        for symbol in symbols:
            if symbol['section'] != section_index:
                continue
            match = re.match(r'^\$([atd])(?:\.|$)', symbol['name'])
            if match:
                mappings.append((symbol['value'], match.group(1)))
            if symbol['type'] in (2, 10):
                if not symbol['value'] & 1:
                    raise VerificationError('Funcao sem marcador Thumb: ' + symbol['name'])
                thumb_functions.append(symbol['name'])
        mappings = sorted(set(mappings))
        if not mappings or mappings[0][0] != section[3]:
            raise VerificationError('Secao executavel sem mapeamento completo: ' + name)
        for index, (address, kind) in enumerate(mappings):
            end = mappings[index + 1][0] if index + 1 < len(mappings) else section[3] + section[5]
            if address < section[3] or address > end or end > section[3] + section[5]:
                raise VerificationError('Mapeamento fora da secao ' + name)
            if kind == 'a':
                raise VerificationError('Encontrado codigo ARM/A32 em 0x%08x (%s).' % (address, name))
            if kind == 't' and (address & 1 or (end - address) & 1):
                raise VerificationError('Regiao Thumb desalinhada em ' + name)
            if address != end:
                regions.append({'section': name, 'begin': address, 'end': end, 'kind': kind})
    if not any(r['kind'] == 't' for r in regions):
        raise VerificationError('Nenhuma regiao Thumb encontrada.')
    for name in ['_start', 'main', 'eth_init', 'fault_report', 'data_abort', 'prefetch_abort',
                 'undefined_exception', 'unexpected_exception']:
        symbol = by_name[name]
        if symbol['type'] != 2 or not symbol['value'] & 1:
            raise VerificationError('Funcao requerida nao e Thumb: ' + name)
        address = symbol['value'] & ~1
        if not any(r['kind'] == 't' and r['begin'] <= address < r['end'] for r in regions):
            raise VerificationError('Funcao fora das regioes Thumb: ' + name)

    def bytes_at(address, length):
        for section in sections:
            if section[1] != 8 and section[3] <= address and address + length <= section[3] + section[5]:
                start = section[4] + address - section[3]
                return data[start:start + length]
        raise VerificationError('Endereco nao encontrado no ELF: 0x%08x' % address)

    vectors = by_name['minimal_vectors']['value']
    if vectors & 31:
        raise VerificationError('VBAR/vetores devem ter alinhamento de 32 bytes, sem bit Thumb no endereco.')
    expected = ['unexpected_exception', 'undefined_exception', 'unexpected_exception',
                'prefetch_abort', 'data_abort', 'unexpected_exception', 'unexpected_exception', 'unexpected_exception']
    entries = []
    for index, target_name in enumerate(expected):
        address = vectors + index * 4
        first, second = struct.unpack('<HH', bytes_at(address, 4))
        if first & 0xf800 != 0xf000 or second & 0xd000 != 0x9000:
            raise VerificationError('Vetor %d nao contem um B.W Thumb de quatro bytes.' % index)
        sign, j1, j2 = (first >> 10) & 1, (second >> 13) & 1, (second >> 11) & 1
        displacement = ((sign << 24) | (((j1 ^ sign) ^ 1) << 23) |
                        (((j2 ^ sign) ^ 1) << 22) | ((first & 0x3ff) << 12) | ((second & 0x7ff) << 1))
        if displacement & (1 << 24):
            displacement -= 1 << 25
        target = (address + 4 + displacement) & 0xffffffff
        if target != by_name[target_name]['value'] & ~1:
            raise VerificationError('Destino incorreto no vetor %d.' % index)
        entries.append({'address': '0x%08x' % address, 'target': target_name})
    return {'verification': 'PASS', 'entry': '0x%08x' % entry,
            'arm_regions': 0, 'thumb_regions': sum(r['kind'] == 't' for r in regions),
            'thumb_functions': len(thumb_functions), 'vectors': entries,
            'undefined_symbols': [], 'elf_sha256': hashlib.sha256(data).hexdigest(),
            'scope': 'Executable regions, mapping symbols, function symbols, entry and vectors; not a hardware test.'}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('elf', type=Path)
    parser.add_argument('--json', dest='json_path', type=Path)
    args = parser.parse_args()
    try:
        result = verify(args.elf)
        if args.json_path:
            args.json_path.parent.mkdir(parents=True, exist_ok=True)
            args.json_path.write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
        print('THUMB OK: entrada %s; %d funcoes Thumb; zero regioes ARM/A32; vetores validos.' %
              (result['entry'], result['thumb_functions']))
        return 0
    except (VerificationError, OSError, ValueError, struct.error) as error:
        print('ERRO THUMB: ' + str(error), file=sys.stderr)
        return 1


if __name__ == '__main__':
    sys.exit(main())
