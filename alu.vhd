library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu is
    port (
        A         : in  STD_LOGIC_VECTOR(31 downto 0);
        B         : in  STD_LOGIC_VECTOR(31 downto 0);
        shamt     : in  STD_LOGIC_VECTOR(4 downto 0);
        Operation : in  STD_LOGIC_VECTOR(2 downto 0);
        Result    : out STD_LOGIC_VECTOR(31 downto 0);
        Zero      : out STD_LOGIC
    );
end alu;

architecture simple of alu is
    signal result_temp : STD_LOGIC_VECTOR(31 downto 0);
begin
    process(A, B, shamt, Operation)
    begin
        case Operation is
            when "000" => result_temp <= A and B;
            when "001" => result_temp <= A or B;
            when "010" => result_temp <= std_logic_vector(unsigned(A) + unsigned(B));
            when "011" => result_temp <= std_logic_vector(shift_left(unsigned(B), to_integer(unsigned(shamt))));
            when "100" => result_temp <= std_logic_vector(shift_right(unsigned(B), to_integer(unsigned(shamt))));
            when "101" => result_temp <= not A;
            when "110" => result_temp <= std_logic_vector(unsigned(A) - unsigned(B));
            when "111" =>
                if signed(A) < signed(B) then
                    result_temp <= X"00000001";
                else
                    result_temp <= X"00000000";
                end if;
            when others => result_temp <= (others => '0');
        end case;
    end process;

    Result <= result_temp;
    Zero <= '1' when result_temp = X"00000000" else '0';
end simple;
