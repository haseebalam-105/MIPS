library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity data_memory is
    port (
        clock       : in  STD_LOGIC;
        reset       : in  STD_LOGIC;
        address     : in  STD_LOGIC_VECTOR(31 downto 0);
        write_data  : in  STD_LOGIC_VECTOR(31 downto 0);
        MemRead     : in  STD_LOGIC;
        MemWrite    : in  STD_LOGIC;
        read_data   : out STD_LOGIC_VECTOR(31 downto 0)
    );
end data_memory;

architecture simple of data_memory is
    type memory_array is array (0 to 15) of STD_LOGIC_VECTOR(31 downto 0);
    -- Array at byte addresses 32, 36, 40 holds 10, 20, 30.
    signal memory : memory_array := (8 => X"0000000A", 9 => X"00000014", 10 => X"0000001E", others => (others => '0'));
begin
    process(clock, reset)
    begin
        if reset = '1' then
            memory <= (8 => X"0000000A", 9 => X"00000014", 10 => X"0000001E", others => (others => '0'));
        elsif rising_edge(clock) then
            if MemWrite = '1' and address(1 downto 0) = "00" and unsigned(address) <= 60 then
                memory(to_integer(unsigned(address(5 downto 2)))) <= write_data;
            end if;
        end if;
    end process;

    process(address, MemRead, memory)
    begin
        read_data <= (others => '0');
        if MemRead = '1' and address(1 downto 0) = "00" and unsigned(address) <= 60 then
            read_data <= memory(to_integer(unsigned(address(5 downto 2))));
        end if;
    end process;
end simple;
