
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mips_top is
    port (
        clock, reset : in STD_LOGIC;

        PC_out          : out STD_LOGIC_VECTOR(31 downto 0);
        instruction_out : out STD_LOGIC_VECTOR(31 downto 0);
        ALU_result_out  : out STD_LOGIC_VECTOR(31 downto 0);
        read_data_out   : out STD_LOGIC_VECTOR(31 downto 0);

        RegDst_out, ALUSrc_out, MemToReg_out, PCSrc_out : out STD_LOGIC;

        RegDst_NA_out, ALUSrc_NA_out,
        MemToReg_NA_out, PCSrc_NA_out : out STD_LOGIC;

        RegWrite_out, MemRead_out, MemWrite_out,
        Branch_out, Zero_out : out STD_LOGIC
    );
end mips_top;

architecture structural of mips_top is

    signal PC, next_PC, pc_plus4 : STD_LOGIC_VECTOR(31 downto 0);

    signal branch_address, jump_address :
        STD_LOGIC_VECTOR(31 downto 0);

    signal instruction : STD_LOGIC_VECTOR(31 downto 0);

    signal read1, read2 : STD_LOGIC_VECTOR(31 downto 0);
    signal sign_immediate : STD_LOGIC_VECTOR(31 downto 0);

    signal write_register : STD_LOGIC_VECTOR(4 downto 0);

    signal write_back, alu_input_b : STD_LOGIC_VECTOR(31 downto 0);
    signal alu_result, memory_data : STD_LOGIC_VECTOR(31 downto 0);

    signal RegDst, ALUSrc, MemToReg : STD_LOGIC;
    signal RegWrite, MemRead, MemWrite : STD_LOGIC;

    signal Branch, PCSrc, Jump : STD_LOGIC;

    signal RegDst_NA, ALUSrc_NA : STD_LOGIC;
    signal MemToReg_NA, PCSrc_NA : STD_LOGIC;

    signal Operation : STD_LOGIC_VECTOR(2 downto 0);
    signal ALUOP : STD_LOGIC_VECTOR(1 downto 0);

    signal zero, branch_taken : STD_LOGIC;

begin

    -- PROGRAM COUNTER
    process(clock, reset)
    begin
        if reset = '1' then
            PC <= (others => '0');

        elsif rising_edge(clock) then
            PC <= next_PC;
        end if;
    end process;


    -- PC + 4
    pc_plus4 <= std_logic_vector(unsigned(PC) + 4);

    sign_immediate <=
        std_logic_vector(resize(signed(instruction(15 downto 0)), 32));


    -- BRANCH TARGET
    branch_address <=
        std_logic_vector(
            unsigned(pc_plus4) +
            shift_left(unsigned(sign_immediate), 2)
        );


    -- BRANCH CONDITION
    branch_taken <=
        Branch and PCSrc and (zero xor instruction(26));


    -- JUMP TARGET
    jump_address <=
        pc_plus4(31 downto 28) &
        instruction(25 downto 0) & "00";


    -- INSTRUCTION MEMORY
    IM: entity work.instruction_memory
        port map (
            address => PC,
            instruction => instruction
        );


    -- CONTROL UNIT
    CU: entity work.control_unit
        port map (
            opcode => instruction(31 downto 26),
            funct => instruction(5 downto 0),

            RegDst => RegDst,
            ALUSrc => ALUSrc,
            MemToReg => MemToReg,

            RegWrite => RegWrite,
            MemRead => MemRead,
            MemWrite => MemWrite,

            Branch => Branch,
            PCSrc => PCSrc,
            Jump => Jump,

            Operation => Operation,
            ALUOP => ALUOP,

            RegDst_NA => RegDst_NA,
            ALUSrc_NA => ALUSrc_NA,
            MemToReg_NA => MemToReg_NA,
            PCSrc_NA => PCSrc_NA
        );


    -- MUX 1: DESTINATION REGISTER
    MUX_REG: entity work.mux2
        generic map (WIDTH => 5)
        port map (
            input0 => instruction(20 downto 16),
            input1 => instruction(15 downto 11),
            sel => RegDst,
            output => write_register
        );


    -- REGISTER FILE
    RF: entity work.register_file
        port map (
            clock => clock,
            reset => reset,

            read_reg1 => instruction(25 downto 21),
            read_reg2 => instruction(20 downto 16),

            write_reg => write_register,
            write_data => write_back,

            reg_write => RegWrite,

            read_data1 => read1,
            read_data2 => read2
        );


    -- MUX 2: ALU INPUT B
    MUX_ALU: entity work.mux2
        generic map (WIDTH => 32)
        port map (
            input0 => read2,
            input1 => sign_immediate,
            sel => ALUSrc,
            output => alu_input_b
        );


    -- ALU
    ALU_UNIT: entity work.alu
        port map (
            A => read1,
            B => alu_input_b,
            shamt => instruction(10 downto 6),
            Operation => Operation,
            Result => alu_result,
            Zero => zero
        );


    -- DATA MEMORY
    DM: entity work.data_memory
        port map (
            clock => clock,
            reset => reset,

            address => alu_result,
            write_data => read2,

            MemRead => MemRead,
            MemWrite => MemWrite,

            read_data => memory_data
        );


    -- MUX 3: WRITE BACK
    MUX_WB: entity work.mux2
        generic map (WIDTH => 32)
        port map (
            input0 => alu_result,
            input1 => memory_data,
            sel => MemToReg,
            output => write_back
        );


    -- PC SELECTION: JUMP > BRANCH > PC + 4
    process(PC, pc_plus4, branch_address,
            jump_address, branch_taken, Jump)
    begin

        if Jump = '1' then

            next_PC <= jump_address;

        elsif branch_taken = '1' then

            next_PC <= branch_address;

        else

            next_PC <= pc_plus4;

        end if;

    end process;


    -- OUTPUTS FOR SIMULATION
    PC_out <= PC;
    instruction_out <= instruction;

    ALU_result_out <= alu_result;
    read_data_out <= memory_data;

    RegDst_out <= RegDst;
    ALUSrc_out <= ALUSrc;
    MemToReg_out <= MemToReg;
    PCSrc_out <= branch_taken;

    RegDst_NA_out <= RegDst_NA;
    ALUSrc_NA_out <= ALUSrc_NA;
    MemToReg_NA_out <= MemToReg_NA;
    PCSrc_NA_out <= PCSrc_NA;

    RegWrite_out <= RegWrite;
    MemRead_out <= MemRead;
    MemWrite_out <= MemWrite;

    Branch_out <= Branch;
    Zero_out <= zero;

end structural;
