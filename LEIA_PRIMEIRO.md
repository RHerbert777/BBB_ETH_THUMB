# BBB_ETH_THUMB

O firmware deste projeto e montado a partir de nove fontes asm/*.s; nao ha
arquivos .c/.h/.i no projeto entregue. Sete fontes foram gerados novamente
pelo GCC a partir dos C originais, preservando suas otimizacoes e trocando
o modo de instrucao para Thumb-2. Startup e Ethernet manual foram adaptados.
Thumb-2 contem instrucoes de 16 e 32 bits; ambas executam no estado Thumb.

## Compilar

```sh
make
make check
```

Requer GNU make, Python 3 e a toolchain arm-none-eabi no PATH. Tambem aceita
make CROSS_COMPILE=/caminho/arm-none-eabi-. Use a mesma versao da toolchain
da geracao para reproduzir o binario comparado. O gcc chama o montador e
conduz o link; este Makefile nao compila C. O runtime -lgcc permanece e
pode mudar de versao, por isso cada novo link passa pela verificacao Thumb.
make clean remove build/ e os binarios, preservando asm/.

## Carregar: a entrada mudou

Copie app deste diretorio para a pasta servida pelo TFTP. No U-Boot:

```text
tftpboot 0x80000000 app
go 0x80000001
```

A carga continua no endereco par 0x80000000. O bit 0 no endereco de entrada
0x80000001 informa a chamada Thumb; nao desloca o arquivo na RAM. Esse
procedimento exige que a build do U-Boot faca a chamada respeitando o bit
Thumb (BX/BLX). Nao existe um stub ARM dentro deste app para compensar um
bootloader que nao ofereca essa passagem. Se parar antes da primeira
mensagem serial, capture a saida; nao troque para go 0x80000000 nesta imagem.

O startup continua desativando MMU/caches com a limpeza necessaria para o
estado herdado do U-Boot. A configuracao de DDR previamente feita pelo
U-Boot e uma pre-condicao, como no projeto anterior. Nao e uma imagem para
boot direto pela ROM nem para substituir MLO. O U-Boot fica fora do app.

## Testes na BBB

No PC da mesma rede, com a configuracao anterior:

```sh
ping -c 4 192.168.1.2
python3 tools/testar_udp.py
```

Confirme IP e porta na sua configuracao original se tiver alterado os C.
O teste UDP opcional usa a porta 49152 no perfil padrao. Esta conversao
passou por compilacao e verificacoes estaticas; nao foi testada em uma BBB.
O SHA do app Thumb e diferente do ARM. A comparacao byte a byte feita pelo
exportador foi entre o Thumb gerado do C e o Thumb montado de asm/.

## O que mudou

- CFLAGS/ARCH/LDFLAGS usam -mthumb no lugar de -marm, mantendo o restante.
- _start e as funcoes manuais sao declarados como Thumb.
- O startup usa LSL seguido de ORR onde ARM aceitava deslocamento por
  registrador dentro do ORR. r9 e temporario nessa fase; flags preservadas.
- A zeragem da BSS usa IT para a instrucao condicional STR.
- SCTLR.TE (bit 30) e habilitado para as excecoes entrarem em Thumb.
- Cada um dos oito vetores usa B.W de quatro bytes, com base alinhada a 32.
- O diagnostico de Undefined Instruction usa LR_und - 2 para Thumb.
- O script de link, os C, a configuracao de rede, watchdog, timer e polling
  foram preservados; nao houve reescrita de lwIP, PHY ou MDIO.

docs/CONVERSAO_MANUAL.patch mostra as alteracoes dos dois fontes manuais.
docs/MAPA_THUMB.md e docs/manifesto_thumb.json registram origens, hashes e flags.
docs/VERIFICACAO_THUMB.json e docs/DESASSEMBLAGEM.txt permitem revisar o ELF.

## Limites da verificacao

tools/verificar_thumb.py le o ELF com a biblioteca padrao do Python. Exige
entrada Thumb em 0x80000001, zero regioes ARM/A32 ($a), funcoes com marcador
Thumb, ausencia de simbolos indefinidos e oito vetores B.W com destinos
corretos. Dados constantes ($d) sao permitidos. A analise inclui os trechos
efetivamente incorporados de libgcc e os thunks gerados pelo linker.
Nao use strip no ELF antes da verificacao. Compilar nao demonstra que
Ethernet e temporizacoes funcionam no hardware: teste ping e UDP na placa.

Os .s gerados mantem diretivas e referencias de depuracao a caminhos C
da geracao; esses caminhos nao sao dependencias para montar nem executar.
Para estudar o C, conserve a pasta original. Otimizacoes como -O2 ja estao
aplicadas nos .s. Mudar -O2 no Makefile Assembly nao recompila o C.
