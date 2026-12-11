# Mapa dos fontes Thumb

| Objeto | Fonte anterior | Fonte novo | Metodo |
| --- | --- | --- | --- |
| `startup.o` | `startup.S` | `asm/startup.s` | Startup convertido para Thumb-2 e pre-processado |
| `main.o` | `main.c` | `asm/main.s` | GCC: mesmo C recompilado com -mthumb, demais opcoes preservadas |
| `platform.o` | `platform.c` | `asm/platform.s` | GCC: mesmo C recompilado com -mthumb, demais opcoes preservadas |
| `runtime.o` | `runtime.c` | `asm/runtime.s` | GCC: mesmo C recompilado com -mthumb, demais opcoes preservadas |
| `net_stack.o` | `net_stack.c` | `asm/net_stack.s` | GCC: mesmo C recompilado com -mthumb, demais opcoes preservadas |
| `eth.o` | `drivers/eth.s` | `asm/eth.s` | Assembly Ethernet manual adaptado para Thumb-2 |
| `eth_hwif.o` | `drivers_C/eth_hwif.c` | `asm/eth_hwif.s` | GCC: mesmo C recompilado com -mthumb, demais opcoes preservadas |
| `mdio_min.o` | `mdio_min.c` | `asm/mdio_min.s` | GCC: mesmo C recompilado com -mthumb, demais opcoes preservadas |
| `phy_min.o` | `phy_min.c` | `asm/phy_min.s` | GCC: mesmo C recompilado com -mthumb, demais opcoes preservadas |
