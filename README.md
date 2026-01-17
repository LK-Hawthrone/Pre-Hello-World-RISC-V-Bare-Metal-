# Pre–Hello World RISC-V (RV32I)

This repository documents the very first bring-up steps of a **bare-metal RISC-V RV32I environment** running on **QEMU**, before any real “Hello World” output exists.

The goal of this project is **not** to print text, but to prove and understand the full execution pipeline:
assembler -> linker >. ELF -> CPU execution // **without** relying on libc, an OS, a BIOS, or OpenSBI.


## What this project does

- Uses **pure RISC-V Assembly (RV32I)**
- Builds a **minimal ELF32 executable**
- Defines a **custom linker script**
- Implements a minimal `_start` entry point
- Boots directly on QEMU using:
  - no BIOS
  - no OpenSBI
  - no runtime
- Executes a tight infinite loop to confirm:
  - correct entry point
  - correct memory mapping
  - real instruction execution on a virtual RISC-V CPU

The CPU load observed on the host machine confirms that the code is actually executing in a bare-metal context.
(Confirmation of this came immediately when the loop got stuck; my laptop fan automatically kicked in because the code was using 100% of the host's CPU.)


## What this project intentionally does NOT do (yet)

- No UART output
- No syscalls
- No libc
- No C code
- No stack setup
- No interrupts
- No compressed instructions (RVC)
- No OpenSBI or supervisor mode

This is a **pre–Hello World** stage by design.


## Target environment

- Architecture: **RISC-V RV32I**
- ABI: **ILP32**
- Execution mode: **Machine mode**
- Emulator: **QEMU (machine `virt`)**
- Toolchain:
  - `riscv64-unknown-elf-as`
  - `riscv64-unknown-elf-ld`
  - `binutils`


## Project motivation

Modern software stacks often hide the boundary between code and machine.
This project exists to **rebuild that intimacy**, starting from the lowest practical level:

- understanding ELF binaries
- controlling the linker
- defining memory layout explicitly
- observing real execution without abstractions

It is meant as a foundation for future work, including:
- UART drivers
- minimal HALs
- verified startup code
- constrained and auditable toolchains


## Current status

✔ Bare-metal execution confirmed  
✔ Correct RV32I ELF generated  
✔ Entry point reached  
✔ Infinite loop executing on QEMU  

Next step: **Hello World without libc**, using direct UART MMIO.


## License

MIT.

I'm so excited about that! 

“Unless the Lord builds the house, the builders labor in vain.” — Psalm 127:1
