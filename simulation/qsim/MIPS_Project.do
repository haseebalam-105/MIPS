onerror {exit -code 1}
vlib work
vlog -work work MIPS_Project.vo
vlog -work work Waveform3.vwf.vt
vsim -novopt -c -t 1ps -L cycloneive_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.mips_top_vlg_vec_tst -voptargs="+acc"
vcd file -direction MIPS_Project.msim.vcd
vcd add -internal mips_top_vlg_vec_tst/*
vcd add -internal mips_top_vlg_vec_tst/i1/*
run -all
quit -f
