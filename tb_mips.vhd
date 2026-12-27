library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_mips is
end tb_mips;

architecture test of tb_mips is
    signal clock, reset : STD_LOGIC := '0';
    signal done : boolean := false;
    signal PC, instruction, alu_result, read_data : STD_LOGIC_VECTOR(31 downto 0);
    signal RegDst, ALUSrc, MemToReg, PCSrc : STD_LOGIC;
    signal RegDst_NA, ALUSrc_NA, MemToReg_NA, PCSrc_NA : STD_LOGIC;
    signal RegWrite, MemRead, MemWrite, Branch, Zero : STD_LOGIC;
begin
    DUT: entity work.mips_top
        port map (
            clock => clock, reset => reset,
            PC_out => PC, instruction_out => instruction,
            ALU_result_out => alu_result, read_data_out => read_data,
            RegDst_out => RegDst, ALUSrc_out => ALUSrc,
            MemToReg_out => MemToReg, PCSrc_out => PCSrc,
            RegDst_NA_out => RegDst_NA, ALUSrc_NA_out => ALUSrc_NA,
            MemToReg_NA_out => MemToReg_NA, PCSrc_NA_out => PCSrc_NA,
            RegWrite_out => RegWrite, MemRead_out => MemRead,
            MemWrite_out => MemWrite, Branch_out => Branch, Zero_out => Zero
        );

    -- The clock stops when the test is done, so "run -all" ends.
    clock <= not clock after 10 ns when not done else '0';

    process
        function reg_name(n : integer) return string is
        begin
            case n is
                when 0 => return "$zero";
                when 8 => return "$t0";   when 9 => return "$t1";
                when 10 => return "$t2";  when 11 => return "$t3";
                when 12 => return "$t4";  when 13 => return "$t5";
                when 14 => return "$t6";  when 15 => return "$t7";
                when 16 => return "$s0";  when 17 => return "$s1";
                when 18 => return "$s2";  when 19 => return "$s3";
                when 20 => return "$s4";  when 21 => return "$s5";
                when 22 => return "$s6";  when 23 => return "$s7";
                when 24 => return "$t8";  when 25 => return "$t9";
                when others => return "other";
            end case;
        end function;

        function num(v : STD_LOGIC_VECTOR) return string is
        begin
            return integer'image(to_integer(signed(v)));
        end function;

        variable dest : integer;

        procedure show_mux(name : string; sel, na : STD_LOGIC) is
        begin
            if na = '1' then
                report name & " = X (don't-care)";
            elsif sel = '1' then
                report name & " = ACTIVE";
            else
                report name & " = INACTIVE";
            end if;
        end procedure;
    begin
        reset <= '1';
        wait for 25 ns;
        reset <= '0';
        wait for 1 ns;

        -- Run until the halt instruction (a branch to itself).
        while instruction /= X"1000FFFF" loop
            report "----------------------------------------";
            show_mux("RegDst", RegDst, RegDst_NA);
            show_mux("ALUSrc", ALUSrc, ALUSrc_NA);
            show_mux("MemToReg", MemToReg, MemToReg_NA);
            show_mux("PC MUX", PCSrc, PCSrc_NA);
            if RegWrite = '1' then
                if RegDst = '1' then
                    dest := to_integer(unsigned(instruction(15 downto 11)));
                else
                    dest := to_integer(unsigned(instruction(20 downto 16)));
                end if;
                if MemToReg = '1' then
                    report "PC=" & num(PC) & "  " & reg_name(dest) & " = " & num(read_data)
                           & "  (loaded from byte address " & num(alu_result) & ")";
                else
                    report "PC=" & num(PC) & "  " & reg_name(dest) & " = " & num(alu_result);
                end if;
            elsif MemWrite = '1' then
                report "PC=" & num(PC) & "  sw " & reg_name(to_integer(unsigned(instruction(20 downto 16))))
                       & " to byte address " & num(alu_result);
            elsif Branch = '1' then
                if instruction(26) = '1' then
                    if PCSrc = '1' then report "PC=" & num(PC) & "  bne TAKEN";
                    else report "PC=" & num(PC) & "  bne NOT taken"; end if;
                else
                    if PCSrc = '1' then report "PC=" & num(PC) & "  beq TAKEN";
                    else report "PC=" & num(PC) & "  beq NOT taken"; end if;
                end if;
            end if;
            wait until rising_edge(clock);
            wait for 1 ns;
        end loop;

        report "Simulation finished.";
        done <= true;
        wait;
    end process;
end test;
