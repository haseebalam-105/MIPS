library verilog;
use verilog.vl_types.all;
entity mips_top is
    port(
        clock           : in     vl_logic;
        reset           : in     vl_logic;
        PC_out          : out    vl_logic_vector(31 downto 0);
        instruction_out : out    vl_logic_vector(31 downto 0);
        ALU_result_out  : out    vl_logic_vector(31 downto 0);
        read_data_out   : out    vl_logic_vector(31 downto 0);
        RegDst_out      : out    vl_logic;
        ALUSrc_out      : out    vl_logic;
        MemToReg_out    : out    vl_logic;
        PCSrc_out       : out    vl_logic;
        RegDst_NA_out   : out    vl_logic;
        ALUSrc_NA_out   : out    vl_logic;
        MemToReg_NA_out : out    vl_logic;
        PCSrc_NA_out    : out    vl_logic;
        RegWrite_out    : out    vl_logic;
        MemRead_out     : out    vl_logic;
        MemWrite_out    : out    vl_logic;
        Branch_out      : out    vl_logic;
        Zero_out        : out    vl_logic
    );
end mips_top;
