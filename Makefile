.DEFAULT_GOAL := all
.DELETE_ON_ERROR:
CROSS_COMPILE := arm-none-eabi-
CC := $(CROSS_COMPILE)gcc
OBJCOPY := $(CROSS_COMPILE)objcopy
SIZE := $(CROSS_COMPILE)size
PYTHON ?= python3

# O Assembly ja contem as otimizacoes aplicadas ao C na origem.
# Nenhuma regra deste Makefile compila .c nem depende de headers .h.
ARCH := -mcpu=cortex-a8 -mfloat-abi=soft -mno-unaligned-access -mthumb
ASFLAGS := $(ARCH) -g
LDFLAGS := -mcpu=cortex-a8 -mfloat-abi=soft -mno-unaligned-access -nostdlib -nostartfiles -static -Wl,--build-id=none,--gc-sections,-T,linker.ld,-Map,rts.map -mthumb
LDLIBS := -lgcc
OBJECTS := build/startup.o \
    build/main.o \
    build/platform.o \
    build/runtime.o \
    build/net_stack.o \
    build/eth.o \
    build/eth_hwif.o \
    build/mdio_min.o \
    build/phy_min.o

.PHONY: all clean
all: app rts.elf

build:
	mkdir -p $@

build/%.o: asm/%.s Makefile | build
	$(CC) $(ASFLAGS) $(AS_EXTRA) -c $< -o $@

rts.elf: $(OBJECTS) linker.ld tools/verificar_thumb.py
	$(CC) $(LDFLAGS) -o $@ $(OBJECTS) $(LDLIBS)
	$(PYTHON) tools/verificar_thumb.py $@ --json docs/VERIFICACAO_THUMB.json
	$(SIZE) $@

app: rts.elf
	$(OBJCOPY) -O binary $< $@

clean:
	rm -rf build app rts.elf rts.map

# asm/ e fonte do projeto; clean nunca remove essa pasta.

.PHONY: check
check: rts.elf
	$(PYTHON) tools/verificar_thumb.py $< --json docs/VERIFICACAO_THUMB.json
