# 4-Bit ALU using Verilog

A simple 4-bit Arithmetic Logic Unit (ALU) designed using Verilog HDL.

## Features

The ALU performs 8 different operations:

- Addition
- Subtraction
- AND
- OR
- XOR
- NOT
- Left Shift
- Right Shift

## Inputs

| Input | Width | Description |
|-------|-------|-------------|
| A | 4-bit | First input |
| B | 4-bit | Second input |
| ALU_Sel | 3-bit | Operation selector |

## Outputs

| Output | Width | Description |
|--------|-------|-------------|
| Result | 4-bit | ALU result |
| Carry | 1-bit | Carry/Borrow/Shift flag |
| Zero | 1-bit | High when result is zero |

