library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux2 is
    generic (WIDTH : integer := 32);
    port (
        input0  : in  STD_LOGIC_VECTOR(WIDTH-1 downto 0);
        input1  : in  STD_LOGIC_VECTOR(WIDTH-1 downto 0);
        sel     : in  STD_LOGIC;
        output  : out STD_LOGIC_VECTOR(WIDTH-1 downto 0)
    );
end mux2;

architecture simple of mux2 is
begin
    process(input0, input1, sel)
    begin
        if sel = '1' then
            output <= input1;
        else
            output <= input0;
        end if;
    end process;
end simple;
