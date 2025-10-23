transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -sv -work work +incdir+D:/Private/Simple_Processor {D:/Private/Simple_Processor/CPU.sv}
vlog -sv -work work +incdir+D:/Private/Simple_Processor {D:/Private/Simple_Processor/Register.sv}
vlog -sv -work work +incdir+D:/Private/Simple_Processor {D:/Private/Simple_Processor/Muxtiplexer.sv}
vlog -sv -work work +incdir+D:/Private/Simple_Processor {D:/Private/Simple_Processor/ALU.sv}
vlog -sv -work work +incdir+D:/Private/Simple_Processor {D:/Private/Simple_Processor/Controller.sv}

vlog -sv -work work +incdir+D:/Private/Simple_Processor {D:/Private/Simple_Processor/CPU_tb.sv}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cyclonev_ver -L cyclonev_hssi_ver -L cyclonev_pcie_hip_ver -L rtl_work -L work -voptargs="+acc"  tb_CPU

add wave *
view structure
view signals
run -all
