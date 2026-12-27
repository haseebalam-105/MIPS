library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity instruction_memory is
    port (
        address     : in  STD_LOGIC_VECTOR(31 downto 0);
        instruction : out STD_LOGIC_VECTOR(31 downto 0)
    );
end instruction_memory;

architecture simple of instruction_memory is
begin
    process(address)
    begin
        case address(6 downto 2) is
		  
		   when "00000" => instruction <= X"20080004"; -- addi $t0,$zero,4
			when "00001" => instruction <= X"20090008"; -- addi $t1,$zero,8
			when "00010" => instruction <= X"01095020"; -- add  $t2,$t0,$t1
			when "00011" => instruction <= X"01285822"; -- sub  $t3,$t1,$t0
			when "00100" => instruction <= X"AD6A0004"; -- sw   $t2,4($t3)
			when "00101" => instruction <= X"8D6C0004"; -- lw   $t4,4($t3)
			when "00110" => instruction <= X"114C0001"; -- beq  $t2,$t4,1abel1
			when "00111" => instruction <= X"20100063"; -- addi $s0,$zero,99 (skipped)
			when "01000" => instruction <= X"20110001"; -- label1: addi $s1,$zero,1
			when "01001" => instruction <= X"08000009"; -- j Exit
			when others  => instruction <= X"00000000";
				
        end case;
    end process;
end simple;
