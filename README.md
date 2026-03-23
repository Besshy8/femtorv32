# femtorv32

Aim to create original ISA and compiler.

### Information
- cpu arch : femtorv32 (original architecture, based on rv32)
- compiler : fmcc (original C compiler)

### Enviroment
- Icarus Verilog / SystemVerilog

### Instruction
- 16bit instruction

|Mnemonic|Machine code|Explanation|
|:------:|:----------:|:---------:|
| PUSH xx | 0x01xx     | load xx to stack|
| OUT    | 0x02xx     | display stack_top value|
| ADD xx | 0x03xx     | add stack_top velue to the second|
| SUB xx | 0x04xx     | substruct stack_top value from the second|
| MUL xx | 0x05xx.    | multiple stack_top velue from the second|
|  POP   | 0x06xx     |  unload stack_top value   |
| END    | 0xFFFF     | finish verilog code|
###### xx is any 8bit value