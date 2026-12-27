library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity register_file is
    port (
        clock       : in  STD_LOGIC;
        reset       : in  STD_LOGIC;
        read_reg1   : in  STD_LOGIC_VECTOR(4 downto 0);
        read_reg2   : in  STD_LOGIC_VECTOR(4 downto 0);
        write_reg   : in  STD_LOGIC_VECTOR(4 downto 0);
        write_data  : in  STD_LOGIC_VECTOR(31 downto 0);
        reg_write   : in  STD_LOGIC;
        read_data1  : out STD_LOGIC_VECTOR(31 downto 0);
        read_data2  : out STD_LOGIC_VECTOR(31 downto 0)
    );
end register_file;

architecture simple of register_file is
    type reg_array is array (0 to 31) of STD_LOGIC_VECTOR(31 downto 0);
    signal registers : reg_array := (others => (others => '0'));
begin
    process(clock, reset)
    begin
        if reset = '1' then
            registers <= (others => (others => '0'));
        elsif rising_edge(clock) then
            if reg_write = '1' and write_reg /= "00000" then
                registers(to_integer(unsigned(write_reg))) <= write_data;
            end if;
        end if;
    end process;

    process(read_reg1, read_reg2, registers)
    begin
        if read_reg1 = "00000" then
            read_data1 <= (others => '0');
        else
            read_data1 <= registers(to_integer(unsigned(read_reg1)));
        end if;

        if read_reg2 = "00000" then
            read_data2 <= (others => '0');
        else
            read_data2 <= registers(to_integer(unsigned(read_reg2)));
        end if;
    end process;
end simple;
