//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
//Date        : Mon Aug  4 18:28:37 2025
//Host        : Sachin running 64-bit major release  (build 9200)
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=10,numReposBlks=10,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=USER,da_axi4_cnt=1,da_bram_cntlr_cnt=3,da_clkrst_cnt=3,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
   (clk_in);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_IN CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_IN, CLK_DOMAIN design_1_clk_in, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input clk_in;

  (* CONN_BUS_INFO = "axi_bram_ctrl_0_BRAM_PORTA xilinx.com:interface:bram:1.0 None ADDR" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [12:0]axi_bram_ctrl_0_BRAM_PORTA_ADDR;
  (* CONN_BUS_INFO = "axi_bram_ctrl_0_BRAM_PORTA xilinx.com:interface:bram:1.0 None CLK" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire axi_bram_ctrl_0_BRAM_PORTA_CLK;
  (* CONN_BUS_INFO = "axi_bram_ctrl_0_BRAM_PORTA xilinx.com:interface:bram:1.0 None DIN" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [31:0]axi_bram_ctrl_0_BRAM_PORTA_DIN;
  (* CONN_BUS_INFO = "axi_bram_ctrl_0_BRAM_PORTA xilinx.com:interface:bram:1.0 None DOUT" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [31:0]axi_bram_ctrl_0_BRAM_PORTA_DOUT;
  (* CONN_BUS_INFO = "axi_bram_ctrl_0_BRAM_PORTA xilinx.com:interface:bram:1.0 None EN" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire axi_bram_ctrl_0_BRAM_PORTA_EN;
  (* CONN_BUS_INFO = "axi_bram_ctrl_0_BRAM_PORTA xilinx.com:interface:bram:1.0 None RST" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire axi_bram_ctrl_0_BRAM_PORTA_RST;
  (* CONN_BUS_INFO = "axi_bram_ctrl_0_BRAM_PORTA xilinx.com:interface:bram:1.0 None WE" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [3:0]axi_bram_ctrl_0_BRAM_PORTA_WE;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 ARADDR" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [31:0]axi_master_0_m_axi_ARADDR;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 ARBURST" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [1:0]axi_master_0_m_axi_ARBURST;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 ARCACHE" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [3:0]axi_master_0_m_axi_ARCACHE;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 ARLEN" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [7:0]axi_master_0_m_axi_ARLEN;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 ARLOCK" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [0:0]axi_master_0_m_axi_ARLOCK;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 ARPROT" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [2:0]axi_master_0_m_axi_ARPROT;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 ARQOS" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [3:0]axi_master_0_m_axi_ARQOS;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 ARREADY" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire axi_master_0_m_axi_ARREADY;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 ARREGION" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [3:0]axi_master_0_m_axi_ARREGION;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 ARSIZE" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [2:0]axi_master_0_m_axi_ARSIZE;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 ARVALID" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire axi_master_0_m_axi_ARVALID;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 AWADDR" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [31:0]axi_master_0_m_axi_AWADDR;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 AWBURST" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [1:0]axi_master_0_m_axi_AWBURST;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 AWCACHE" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [3:0]axi_master_0_m_axi_AWCACHE;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 AWLEN" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [7:0]axi_master_0_m_axi_AWLEN;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 AWLOCK" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [0:0]axi_master_0_m_axi_AWLOCK;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 AWPROT" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [2:0]axi_master_0_m_axi_AWPROT;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 AWQOS" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [3:0]axi_master_0_m_axi_AWQOS;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 AWREADY" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire axi_master_0_m_axi_AWREADY;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 AWREGION" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [3:0]axi_master_0_m_axi_AWREGION;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 AWSIZE" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [2:0]axi_master_0_m_axi_AWSIZE;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 AWVALID" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire axi_master_0_m_axi_AWVALID;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 BREADY" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire axi_master_0_m_axi_BREADY;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 BRESP" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [1:0]axi_master_0_m_axi_BRESP;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 BVALID" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire axi_master_0_m_axi_BVALID;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 RDATA" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [31:0]axi_master_0_m_axi_RDATA;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 RLAST" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire axi_master_0_m_axi_RLAST;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 RREADY" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire axi_master_0_m_axi_RREADY;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 RRESP" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [1:0]axi_master_0_m_axi_RRESP;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 RVALID" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire axi_master_0_m_axi_RVALID;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 WDATA" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [31:0]axi_master_0_m_axi_WDATA;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 WLAST" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire axi_master_0_m_axi_WLAST;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 WREADY" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire axi_master_0_m_axi_WREADY;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 WSTRB" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [3:0]axi_master_0_m_axi_WSTRB;
  (* CONN_BUS_INFO = "axi_master_0_m_axi xilinx.com:interface:aximm:1.0 AXI4 WVALID" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire axi_master_0_m_axi_WVALID;
  wire [3:0]axi_master_0_state_stat;
  wire [31:0]blk_mem_gen_0_doutb;
  wire clk_in;
  wire clk_wiz_0_clk_out1;
  wire clk_wiz_0_locked;
  wire [0:0]idle_in;
  wire [0:0]proc_sys_reset_0_peripheral_aresetn;
  wire [31:0]vio_0_probe_out0;
  wire [0:0]vio_0_probe_out1;
  wire [0:0]vio_0_probe_out2;
  wire [31:0]xlconstant_0_dout;
  wire [3:0]xlconstant_1_dout;

  design_1_axi_bram_ctrl_0_2 axi_bram_ctrl_0
       (.bram_addr_a(axi_bram_ctrl_0_BRAM_PORTA_ADDR),
        .bram_clk_a(axi_bram_ctrl_0_BRAM_PORTA_CLK),
        .bram_en_a(axi_bram_ctrl_0_BRAM_PORTA_EN),
        .bram_rddata_a(axi_bram_ctrl_0_BRAM_PORTA_DOUT),
        .bram_rst_a(axi_bram_ctrl_0_BRAM_PORTA_RST),
        .bram_we_a(axi_bram_ctrl_0_BRAM_PORTA_WE),
        .bram_wrdata_a(axi_bram_ctrl_0_BRAM_PORTA_DIN),
        .s_axi_aclk(clk_wiz_0_clk_out1),
        .s_axi_araddr(axi_master_0_m_axi_ARADDR[12:0]),
        .s_axi_arburst(axi_master_0_m_axi_ARBURST),
        .s_axi_arcache(axi_master_0_m_axi_ARCACHE),
        .s_axi_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .s_axi_arlen(axi_master_0_m_axi_ARLEN),
        .s_axi_arlock(axi_master_0_m_axi_ARLOCK),
        .s_axi_arprot(axi_master_0_m_axi_ARPROT),
        .s_axi_arready(axi_master_0_m_axi_ARREADY),
        .s_axi_arsize(axi_master_0_m_axi_ARSIZE),
        .s_axi_arvalid(axi_master_0_m_axi_ARVALID),
        .s_axi_awaddr(axi_master_0_m_axi_AWADDR[12:0]),
        .s_axi_awburst(axi_master_0_m_axi_AWBURST),
        .s_axi_awcache(axi_master_0_m_axi_AWCACHE),
        .s_axi_awlen(axi_master_0_m_axi_AWLEN),
        .s_axi_awlock(axi_master_0_m_axi_AWLOCK),
        .s_axi_awprot(axi_master_0_m_axi_AWPROT),
        .s_axi_awready(axi_master_0_m_axi_AWREADY),
        .s_axi_awsize(axi_master_0_m_axi_AWSIZE),
        .s_axi_awvalid(axi_master_0_m_axi_AWVALID),
        .s_axi_bready(axi_master_0_m_axi_BREADY),
        .s_axi_bresp(axi_master_0_m_axi_BRESP),
        .s_axi_bvalid(axi_master_0_m_axi_BVALID),
        .s_axi_rdata(axi_master_0_m_axi_RDATA),
        .s_axi_rlast(axi_master_0_m_axi_RLAST),
        .s_axi_rready(axi_master_0_m_axi_RREADY),
        .s_axi_rresp(axi_master_0_m_axi_RRESP),
        .s_axi_rvalid(axi_master_0_m_axi_RVALID),
        .s_axi_wdata(axi_master_0_m_axi_WDATA),
        .s_axi_wlast(axi_master_0_m_axi_WLAST),
        .s_axi_wready(axi_master_0_m_axi_WREADY),
        .s_axi_wstrb(axi_master_0_m_axi_WSTRB),
        .s_axi_wvalid(axi_master_0_m_axi_WVALID));
  design_1_axi_master_0_0 axi_master_0
       (.idle_in(idle_in),
        .m_axi_araddr(axi_master_0_m_axi_ARADDR),
        .m_axi_arburst(axi_master_0_m_axi_ARBURST),
        .m_axi_arcache(axi_master_0_m_axi_ARCACHE),
        .m_axi_arlen(axi_master_0_m_axi_ARLEN),
        .m_axi_arlock(axi_master_0_m_axi_ARLOCK),
        .m_axi_arprot(axi_master_0_m_axi_ARPROT),
        .m_axi_arqos(axi_master_0_m_axi_ARQOS),
        .m_axi_arready(axi_master_0_m_axi_ARREADY),
        .m_axi_arregion(axi_master_0_m_axi_ARREGION),
        .m_axi_arsize(axi_master_0_m_axi_ARSIZE),
        .m_axi_arvalid(axi_master_0_m_axi_ARVALID),
        .m_axi_awaddr(axi_master_0_m_axi_AWADDR),
        .m_axi_awburst(axi_master_0_m_axi_AWBURST),
        .m_axi_awcache(axi_master_0_m_axi_AWCACHE),
        .m_axi_awlen(axi_master_0_m_axi_AWLEN),
        .m_axi_awlock(axi_master_0_m_axi_AWLOCK),
        .m_axi_awprot(axi_master_0_m_axi_AWPROT),
        .m_axi_awqos(axi_master_0_m_axi_AWQOS),
        .m_axi_awready(axi_master_0_m_axi_AWREADY),
        .m_axi_awregion(axi_master_0_m_axi_AWREGION),
        .m_axi_awsize(axi_master_0_m_axi_AWSIZE),
        .m_axi_awvalid(axi_master_0_m_axi_AWVALID),
        .m_axi_bready(axi_master_0_m_axi_BREADY),
        .m_axi_bresp(axi_master_0_m_axi_BRESP),
        .m_axi_bvalid(axi_master_0_m_axi_BVALID),
        .m_axi_rdata(axi_master_0_m_axi_RDATA),
        .m_axi_rlast(axi_master_0_m_axi_RLAST),
        .m_axi_rready(axi_master_0_m_axi_RREADY),
        .m_axi_rresp(axi_master_0_m_axi_RRESP),
        .m_axi_rvalid(axi_master_0_m_axi_RVALID),
        .m_axi_wdata(axi_master_0_m_axi_WDATA),
        .m_axi_wlast(axi_master_0_m_axi_WLAST),
        .m_axi_wready(axi_master_0_m_axi_WREADY),
        .m_axi_wstrb(axi_master_0_m_axi_WSTRB),
        .m_axi_wvalid(axi_master_0_m_axi_WVALID),
        .s_aclk(clk_wiz_0_clk_out1),
        .s_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .state_stat(axi_master_0_state_stat));
  design_1_blk_mem_gen_0_3 blk_mem_gen_0
       (.addra({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,axi_bram_ctrl_0_BRAM_PORTA_ADDR}),
        .addrb(vio_0_probe_out0),
        .clka(axi_bram_ctrl_0_BRAM_PORTA_CLK),
        .clkb(clk_wiz_0_clk_out1),
        .dina(axi_bram_ctrl_0_BRAM_PORTA_DIN),
        .dinb(xlconstant_0_dout),
        .douta(axi_bram_ctrl_0_BRAM_PORTA_DOUT),
        .doutb(blk_mem_gen_0_doutb),
        .ena(axi_bram_ctrl_0_BRAM_PORTA_EN),
        .enb(vio_0_probe_out1),
        .rsta(axi_bram_ctrl_0_BRAM_PORTA_RST),
        .rstb(vio_0_probe_out2),
        .wea(axi_bram_ctrl_0_BRAM_PORTA_WE),
        .web(xlconstant_1_dout));
  design_1_clk_wiz_0_0 clk_wiz_0
       (.clk_in1(clk_in),
        .clk_out1(clk_wiz_0_clk_out1),
        .locked(clk_wiz_0_locked));
  design_1_ila_0_0 ila_0
       (.clk(clk_wiz_0_clk_out1),
        .probe0(axi_master_0_state_stat));
  design_1_proc_sys_reset_0_0 proc_sys_reset_0
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(clk_wiz_0_locked),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .slowest_sync_clk(clk_wiz_0_clk_out1));
  design_1_system_ila_0_2 system_ila_0
       (.SLOT_0_AXI_araddr(axi_master_0_m_axi_ARADDR),
        .SLOT_0_AXI_arburst(axi_master_0_m_axi_ARBURST),
        .SLOT_0_AXI_arcache(axi_master_0_m_axi_ARCACHE),
        .SLOT_0_AXI_arlen(axi_master_0_m_axi_ARLEN),
        .SLOT_0_AXI_arlock(axi_master_0_m_axi_ARLOCK),
        .SLOT_0_AXI_arprot(axi_master_0_m_axi_ARPROT),
        .SLOT_0_AXI_arqos(axi_master_0_m_axi_ARQOS),
        .SLOT_0_AXI_arready(axi_master_0_m_axi_ARREADY),
        .SLOT_0_AXI_arregion(axi_master_0_m_axi_ARREGION),
        .SLOT_0_AXI_arsize(axi_master_0_m_axi_ARSIZE),
        .SLOT_0_AXI_arvalid(axi_master_0_m_axi_ARVALID),
        .SLOT_0_AXI_awaddr(axi_master_0_m_axi_AWADDR),
        .SLOT_0_AXI_awburst(axi_master_0_m_axi_AWBURST),
        .SLOT_0_AXI_awcache(axi_master_0_m_axi_AWCACHE),
        .SLOT_0_AXI_awlen(axi_master_0_m_axi_AWLEN),
        .SLOT_0_AXI_awlock(axi_master_0_m_axi_AWLOCK),
        .SLOT_0_AXI_awprot(axi_master_0_m_axi_AWPROT),
        .SLOT_0_AXI_awqos(axi_master_0_m_axi_AWQOS),
        .SLOT_0_AXI_awready(axi_master_0_m_axi_AWREADY),
        .SLOT_0_AXI_awregion(axi_master_0_m_axi_AWREGION),
        .SLOT_0_AXI_awsize(axi_master_0_m_axi_AWSIZE),
        .SLOT_0_AXI_awvalid(axi_master_0_m_axi_AWVALID),
        .SLOT_0_AXI_bready(axi_master_0_m_axi_BREADY),
        .SLOT_0_AXI_bresp(axi_master_0_m_axi_BRESP),
        .SLOT_0_AXI_bvalid(axi_master_0_m_axi_BVALID),
        .SLOT_0_AXI_rdata(axi_master_0_m_axi_RDATA),
        .SLOT_0_AXI_rlast(axi_master_0_m_axi_RLAST),
        .SLOT_0_AXI_rready(axi_master_0_m_axi_RREADY),
        .SLOT_0_AXI_rresp(axi_master_0_m_axi_RRESP),
        .SLOT_0_AXI_rvalid(axi_master_0_m_axi_RVALID),
        .SLOT_0_AXI_wdata(axi_master_0_m_axi_WDATA),
        .SLOT_0_AXI_wlast(axi_master_0_m_axi_WLAST),
        .SLOT_0_AXI_wready(axi_master_0_m_axi_WREADY),
        .SLOT_0_AXI_wstrb(axi_master_0_m_axi_WSTRB),
        .SLOT_0_AXI_wvalid(axi_master_0_m_axi_WVALID),
        .SLOT_1_BRAM_addr(axi_bram_ctrl_0_BRAM_PORTA_ADDR),
        .SLOT_1_BRAM_clk(axi_bram_ctrl_0_BRAM_PORTA_CLK),
        .SLOT_1_BRAM_din(axi_bram_ctrl_0_BRAM_PORTA_DIN),
        .SLOT_1_BRAM_dout(axi_bram_ctrl_0_BRAM_PORTA_DOUT),
        .SLOT_1_BRAM_en(axi_bram_ctrl_0_BRAM_PORTA_EN),
        .SLOT_1_BRAM_rst(axi_bram_ctrl_0_BRAM_PORTA_RST),
        .SLOT_1_BRAM_we(axi_bram_ctrl_0_BRAM_PORTA_WE),
        .clk(clk_wiz_0_clk_out1),
        .resetn(proc_sys_reset_0_peripheral_aresetn));
  design_1_vio_0_0 vio_0
       (.clk(clk_wiz_0_clk_out1),
        .probe_in0(blk_mem_gen_0_doutb),
        .probe_out0(vio_0_probe_out0),
        .probe_out1(vio_0_probe_out1),
        .probe_out2(vio_0_probe_out2),
        .probe_out3(idle_in));
  design_1_xlconstant_0_1 xlconstant_0
       (.dout(xlconstant_0_dout));
  design_1_xlconstant_1_0 xlconstant_1
       (.dout(xlconstant_1_dout));
endmodule
