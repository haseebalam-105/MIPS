
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity control_unit is
    port (
        opcode      : in  STD_LOGIC_VECTOR(5 downto 0);
        funct       : in  STD_LOGIC_VECTOR(5 downto 0);

        RegDst      : out STD_LOGIC;
        ALUSrc      : out STD_LOGIC;
        MemToReg    : out STD_LOGIC;
        RegWrite    : out STD_LOGIC;
        MemRead     : out STD_LOGIC;
        MemWrite    : out STD_LOGIC;
        Branch      : out STD_LOGIC;
        PCSrc       : out STD_LOGIC;
        Jump        : out STD_LOGIC;

        Operation   : out STD_LOGIC_VECTOR(2 downto 0);
        ALUOP       : out STD_LOGIC_VECTOR(1 downto 0);

        RegDst_NA   : out STD_LOGIC;
        ALUSrc_NA   : out STD_LOGIC;
        MemToReg_NA : out STD_LOGIC;
        PCSrc_NA    : out STD_LOGIC
    );
end control_unit;

architecture simple of control_unit is
begin

    process(opcode, funct)
    begin

        -- Default control values
        RegDst <= '0';
        ALUSrc <= '0';
        MemToReg <= '0';

        RegWrite <= '0';
        MemRead <= '0';
        MemWrite <= '0';

        Branch <= '0';
        PCSrc <= '0';
        Jump <= '0';

        Operation <= "010";
        ALUOP <= "00";

        -- NA defaults
        RegDst_NA <= '0';
        ALUSrc_NA <= '0';
        MemToReg_NA <= '0';
        PCSrc_NA <= '0';

        -- R-TYPE INSTRUCTIONS
        if opcode = "000000" then

            RegDst <= '1';
            RegWrite <= '1';
            ALUOP <= "10";

            case funct is

                when "100000" =>
                    Operation <= "010"; -- ADD

                when "100010" =>
                    Operation <= "110"; -- SUB

                when "100100" =>
                    Operation <= "000"; -- AND

                when "100101" =>
                    Operation <= "001"; -- OR

                when "100111" =>
                    Operation <= "101"; -- NOT

                when "000000" =>
                    Operation <= "011"; -- SLL

                when "000010" =>
                    Operation <= "100"; -- SRL

                when "101010" =>
                    Operation <= "111"; -- SLT

                when others =>
                    Operation <= "010";

            end case;

        -- LW
        elsif opcode = "100011" then

            RegDst <= '0';
            ALUSrc <= '1';
            MemToReg <= '1';

            RegWrite <= '1';
            MemRead <= '1';

            Operation <= "010";
            ALUOP <= "00";

        -- SW
        elsif opcode = "101011" then

            RegDst <= '0';
            RegDst_NA <= '1';

            ALUSrc <= '1';

            MemToReg <= '0';
            MemToReg_NA <= '1';

            MemWrite <= '1';

            Operation <= "010";
            ALUOP <= "00";

        -- BEQ
        elsif opcode = "000100" then

            RegDst <= '0';
            RegDst_NA <= '1';

            ALUSrc <= '0';

            MemToReg <= '0';
            MemToReg_NA <= '1';

            Branch <= '1';
            PCSrc <= '1';

            Operation <= "110";
            ALUOP <= "01";

        -- ADDI
        elsif opcode = "001000" then

            RegDst <= '0';
            ALUSrc <= '1';
            MemToReg <= '0';

            RegWrite <= '1';

            Operation <= "010";
            ALUOP <= "00";

        -- SLTI
        elsif opcode = "001010" then

            RegDst <= '0';
            ALUSrc <= '1';
            MemToReg <= '0';

            RegWrite <= '1';

            Operation <= "111";
            ALUOP <= "00";

        -- BNE
        elsif opcode = "000101" then

            RegDst <= '0';
            RegDst_NA <= '1';

            ALUSrc <= '0';

            MemToReg <= '0';
            MemToReg_NA <= '1';

            Branch <= '1';
            PCSrc <= '1';

            Operation <= "110";
            ALUOP <= "01";

        -- JUMP
        elsif opcode = "000010" then

            Jump <= '1';

    end if;

    end process;

end simple;
