# DSi Menu hook for modern Wi-Fi

`hook.s` is the hook that hiyaCFW puts into the ARM7 code of the DSi Menu (launcher v512 on the SD card) when
modern Wi-Fi is on (`MODERN_WIFI=1` in `sd:/_nds/nds-bootstrap.ini`), see `syncMenuHook` in `arm9/source/main.cpp`.
The words there are this file assembled:

```
arm-none-eabi-as -mcpu=arm7tdmi hook.s -o hook.o
arm-none-eabi-ld -T hook.ld --defsym=PREPARE_DS=0x037A3A38 --defsym=PM_WRITE=0x037A3A6C hook.o -o hook.elf
arm-none-eabi-objcopy -O binary -j .hook hook.elf hook.bin
```

Addresses are where the code runs in the ARM7's WRAM. The launcher itself is not part of this repository.
