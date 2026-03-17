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
| MOV xx | 0x01xx     | load xx to reg0|
| OUT    | 0x02xx     | display reg0 value|
| ADD xx | 0x03xx     | add xx to reg0|
| SUB xx | 0x04xx     | substruct xx from reg0|
| MUL xx | 0x05xx.    | multiple xx from reg0 |
| END    | 0xFFFF     | finish verilog code|
###### xx is any 8bit value