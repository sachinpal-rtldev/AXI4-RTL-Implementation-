vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xilinx_vip
vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/xil_defaultlib
vlib modelsim_lib/msim/lib_cdc_v1_0_3
vlib modelsim_lib/msim/proc_sys_reset_v5_0_16
vlib modelsim_lib/msim/gigantic_mux
vlib modelsim_lib/msim/smartconnect_v1_0
vlib modelsim_lib/msim/axi_protocol_checker_v2_0_19
vlib modelsim_lib/msim/xlconcat_v2_1_6
vlib modelsim_lib/msim/xlconstant_v1_1_9
vlib modelsim_lib/msim/axi_bram_ctrl_v4_1_11
vlib modelsim_lib/msim/blk_mem_gen_v8_4_9

vmap xilinx_vip modelsim_lib/msim/xilinx_vip
vmap xpm modelsim_lib/msim/xpm
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib
vmap lib_cdc_v1_0_3 modelsim_lib/msim/lib_cdc_v1_0_3
vmap proc_sys_reset_v5_0_16 modelsim_lib/msim/proc_sys_reset_v5_0_16
vmap gigantic_mux modelsim_lib/msim/gigantic_mux
vmap smartconnect_v1_0 modelsim_lib/msim/smartconnect_v1_0
vmap axi_protocol_checker_v2_0_19 modelsim_lib/msim/axi_protocol_checker_v2_0_19
vmap xlconcat_v2_1_6 modelsim_lib/msim/xlconcat_v2_1_6
vmap xlconstant_v1_1_9 modelsim_lib/msim/xlconstant_v1_1_9
vmap axi_bram_ctrl_v4_1_11 modelsim_lib/msim/axi_bram_ctrl_v4_1_11
vmap blk_mem_gen_v8_4_9 modelsim_lib/msim/blk_mem_gen_v8_4_9

vlog -work xilinx_vip  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_protocol_checker_v2_0_19 "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_protocol_checker_v2_0_19 "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/3cbc" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/814a/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/1017/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/4506/hdl" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/52c0/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/2276/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" \
"C:/Xilinx/Vivado/2024.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"C:/Xilinx/Vivado/2024.2/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"C:/Xilinx/Vivado/2024.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm  -93  \
"C:/Xilinx/Vivado/2024.2/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/3cbc" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/814a/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/1017/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/4506/hdl" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/52c0/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/2276/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_axi_master_0_0/sim/design_1_axi_master_0_0.v" \
"../../../bd/design_1/ip/design_1_clk_wiz_0_0/design_1_clk_wiz_0_0_clk_wiz.v" \
"../../../bd/design_1/ip/design_1_clk_wiz_0_0/design_1_clk_wiz_0_0.v" \

vcom -work lib_cdc_v1_0_3  -93  \
"../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/2a4f/hdl/lib_cdc_v1_0_rfs.vhd" \

vcom -work proc_sys_reset_v5_0_16  -93  \
"../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/0831/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \

vcom -work xil_defaultlib  -93  \
"../../../bd/design_1/ip/design_1_proc_sys_reset_0_0/sim/design_1_proc_sys_reset_0_0.vhd" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/3cbc" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/814a/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/1017/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/4506/hdl" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/52c0/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/2276/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_vio_0_0/sim/design_1_vio_0_0.v" \
"../../../bd/design_1/ip/design_1_system_ila_0_2/bd_0/sim/bd_378d.v" \
"../../../bd/design_1/ip/design_1_system_ila_0_2/bd_0/ip/ip_0/sim/bd_378d_ila_lib_0.v" \

vlog -work gigantic_mux  -incr -mfcu  "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/3cbc" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/814a/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/1017/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/4506/hdl" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/52c0/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/2276/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" \
"../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/96a0/hdl/gigantic_mux_v1_0_cntr.v" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/3cbc" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/814a/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/1017/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/4506/hdl" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/52c0/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/2276/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_system_ila_0_2/bd_0/ip/ip_1/bd_378d_g_inst_0_gigantic_mux.v" \
"../../../bd/design_1/ip/design_1_system_ila_0_2/bd_0/ip/ip_1/sim/bd_378d_g_inst_0.v" \

vlog -work smartconnect_v1_0  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_protocol_checker_v2_0_19 "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/3cbc" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/814a/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/1017/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/4506/hdl" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/52c0/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/2276/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" \
"../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/sc_util_v1_0_vl_rfs.sv" \

vlog -work axi_protocol_checker_v2_0_19  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_protocol_checker_v2_0_19 "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/3cbc" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/814a/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/1017/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/4506/hdl" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/52c0/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/2276/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" \
"../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/0a63/hdl/axi_protocol_checker_v2_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_protocol_checker_v2_0_19 "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/3cbc" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/814a/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/1017/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/4506/hdl" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/52c0/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/2276/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_system_ila_0_2/bd_0/ip/ip_2/sim/bd_378d_slot_0_apc_0.sv" \

vlog -work xlconcat_v2_1_6  -incr -mfcu  "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/3cbc" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/814a/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/1017/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/4506/hdl" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/52c0/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/2276/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" \
"../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/6120/hdl/xlconcat_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/3cbc" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/814a/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/1017/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/4506/hdl" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/52c0/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/2276/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_system_ila_0_2/bd_0/ip/ip_3/sim/bd_378d_slot_0_aw_0.v" \
"../../../bd/design_1/ip/design_1_system_ila_0_2/bd_0/ip/ip_4/sim/bd_378d_slot_0_w_0.v" \
"../../../bd/design_1/ip/design_1_system_ila_0_2/bd_0/ip/ip_5/sim/bd_378d_slot_0_b_0.v" \
"../../../bd/design_1/ip/design_1_system_ila_0_2/bd_0/ip/ip_6/sim/bd_378d_slot_0_ar_0.v" \
"../../../bd/design_1/ip/design_1_system_ila_0_2/bd_0/ip/ip_7/sim/bd_378d_slot_0_r_0.v" \
"../../../bd/design_1/ip/design_1_system_ila_0_2/sim/design_1_system_ila_0_2.v" \
"../../../bd/design_1/ip/design_1_ila_0_0/sim/design_1_ila_0_0.v" \

vlog -work xlconstant_v1_1_9  -incr -mfcu  "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/3cbc" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/814a/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/1017/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/4506/hdl" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/52c0/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/2276/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" \
"../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/e2d2/hdl/xlconstant_v1_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/3cbc" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/814a/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/1017/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/4506/hdl" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/52c0/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/2276/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_xlconstant_0_1/sim/design_1_xlconstant_0_1.v" \

vcom -work axi_bram_ctrl_v4_1_11  -93  \
"../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/df79/hdl/axi_bram_ctrl_v4_1_rfs.vhd" \

vcom -work xil_defaultlib  -93  \
"../../../bd/design_1/ip/design_1_axi_bram_ctrl_0_2/sim/design_1_axi_bram_ctrl_0_2.vhd" \

vlog -work blk_mem_gen_v8_4_9  -incr -mfcu  "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/3cbc" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/814a/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/1017/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/4506/hdl" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/52c0/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/2276/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" \
"../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/5ec1/simulation/blk_mem_gen_v8_4.v" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/3cbc" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/814a/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/1017/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/4506/hdl" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/52c0/hdl/verilog" "+incdir+../../../../axi_bram_ctrl.gen/sources_1/bd/design_1/ipshared/2276/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_blk_mem_gen_0_3/sim/design_1_blk_mem_gen_0_3.v" \
"../../../bd/design_1/sim/design_1.v" \

vlog -work xil_defaultlib \
"glbl.v"

