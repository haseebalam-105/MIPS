library verilog;
use verilog.vl_types.all;
entity mips_top_vlg_check_tst is
    port(
        ALU_result_out  : in     vl_logic_vector(31 downto 0);
        ALUSrc_NA_out   : in     vl_logic;
        ALUSrc_out      : in     vl_logic;
        Branch_out      : in     vl_logic;
        instruction_out : in     vl_logic_vector(31 downto 0);
        MemRead_out     : in     vl_logic;
        MemToReg_NA_out : in     vl_logic;
        MemToReg_out    : in     vl_logic;
        MemWrite_out    : in     vl_logic;
        PC_out          : in     vl_logic_vector(31 downto 0);
        PCSrc_NA_out    : in     vl_logic;
        PCSrc_out       : in     vl_logic;
        read_data_out   : in     vl_logic_vector(31 downto 0);
        RegDst_NA_out   : in     vl_logic;
        RegDst_out      : in     vl_logic;
        RegWrite_out    : in     vl_logic;
        Zero_out        : in     vl_logic;
        sampler_rx      : in     vl_logic
    );
end mips_top_vlg_check_tst;
