# MIPS Processor Project

VHDL implementation of a small 32-bit MIPS processor. The design includes the
processor datapath, control unit, register file, instruction memory, data
memory, ALU, and multiplexers.

## Project Structure

- `mips_top.vhd` - Top-level processor datapath
- `control_unit.vhd` - Instruction decoding and control signals
- `alu.vhd` - Arithmetic and logic operations
- `register_file.vhd` - Register storage
- `instruction_memory.vhd` - Program instruction storage
- `data_memory.vhd` - Data memory
- `mux2.vhd` - Parameterized 2-to-1 multiplexer
- `tb_mips.vhd` - MIPS processor testbench
- `MIPS_Project.qpf` - Intel Quartus Prime project file

## Supported Operations

- R-type arithmetic and logic instructions
- `lw` and `sw`
- `addi` and `slti`
- `beq` and `bne`
- Jump instructions

## Simulation

Open `MIPS_Project.qpf` in Intel Quartus Prime, compile the project, and run
`tb_mips.vhd` using the configured simulation tools.
