// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Mon Aug  4 13:13:18 2025
// Host        : Sachin running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top design_1_blk_mem_gen_0_3 -prefix
//               design_1_blk_mem_gen_0_3_ design_1_blk_mem_gen_0_0_sim_netlist.v
// Design      : design_1_blk_mem_gen_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_blk_mem_gen_0_0,blk_mem_gen_v8_4_9,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_9,Vivado 2024.2" *) 
(* NotValidForBitStream *)
module design_1_blk_mem_gen_0_3
   (clka,
    rsta,
    ena,
    wea,
    addra,
    dina,
    douta,
    clkb,
    rstb,
    enb,
    web,
    addrb,
    dinb,
    doutb,
    rsta_busy,
    rstb_busy);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 4096, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE BRAM_CTRL, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA RST" *) input rsta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [3:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [31:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [31:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_mode = "slave BRAM_PORTB" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE BRAM_CTRL, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB RST" *) input rstb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB WE" *) input [3:0]web;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [31:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DIN" *) input [31:0]dinb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [31:0]doutb;
  output rsta_busy;
  output rstb_busy;

  wire [31:0]addra;
  wire [31:0]addrb;
  wire clka;
  wire clkb;
  wire [31:0]dina;
  wire [31:0]dinb;
  wire [31:0]douta;
  wire [31:0]doutb;
  wire ena;
  wire enb;
  wire rsta;
  wire rsta_busy;
  wire rstb;
  wire rstb_busy;
  wire [3:0]wea;
  wire [3:0]web;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [31:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "32" *) 
  (* C_ADDRB_WIDTH = "32" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "8" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "0" *) 
  (* C_COUNT_36K_BRAM = "2" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "1" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "1" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     10.7492 mW" *) 
  (* C_FAMILY = "zynq" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "1" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "1" *) 
  (* C_HAS_RSTB = "1" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "NONE" *) 
  (* C_INIT_FILE_NAME = "no_coe_file_loaded" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "0" *) 
  (* C_MEM_TYPE = "2" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "2048" *) 
  (* C_READ_DEPTH_B = "2048" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "32" *) 
  (* C_READ_WIDTH_B = "32" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "1" *) 
  (* C_USE_BYTE_WEA = "1" *) 
  (* C_USE_BYTE_WEB = "1" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "4" *) 
  (* C_WEB_WIDTH = "4" *) 
  (* C_WRITE_DEPTH_A = "2048" *) 
  (* C_WRITE_DEPTH_B = "2048" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "32" *) 
  (* C_WRITE_WIDTH_B = "32" *) 
  (* C_XDEVICEFAMILY = "zynq" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  design_1_blk_mem_gen_0_3_blk_mem_gen_v8_4_9 U0
       (.addra({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addra[12:2],1'b0,1'b0}),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addrb[12:2],1'b0,1'b0}),
        .clka(clka),
        .clkb(clkb),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb(dinb),
        .douta(douta),
        .doutb(doutb),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(enb),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[31:0]),
        .regcea(1'b1),
        .regceb(1'b1),
        .rsta(rsta),
        .rsta_busy(rsta_busy),
        .rstb(rstb),
        .rstb_busy(rstb_busy),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[31:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[31:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(web));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2024.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
FPXllyX2NFs/RMngGqZy2bLYbZr92CdofeZrJOHklWXExpaPgHNYp2Lzm4MnflbnrfSkCmLwwKT5
zfRgEip7FKQ5Zhb73p0MAIADixBZ/ZRt4hQkJL0T9brm0waLHfanjnov2aCX6jN3LbQc3ujmDga6
Dd73k78u4xjRTDv1/P4=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
kr7VKKvChFoiyRCReag+OvU3jnmG9pN0cv+BxhNmMKLthg/ksgNZyU3L+fQ7cmIQELtlUjwjkBAP
Jjq5RsCnHbJxj+Ys1GNhriiBsxLqxWCP8onhAVvgZN2xZFOih0UWpqlU8NVP8Eww1ohvkDgxTstC
3kDmYehxIUJjqCC/mgRZmuezqugrFdubYmBoz16tUvD17iA5qqCIMS9xSIXYp2LBNekmWEwrVqzu
R4koEo4UlXl/CEw0XY3QvMoHnlXgu6N/6sc+nxZtKSwjiMVvGnZE9UVvJPAC3Hn3zKFGlK53mmGO
Tj0dWzhwX0ahSYzkyJC/HLdbGZmriL2UNvDyFw==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
CaLc9FGt3AdRHfNtGAsGFY/QEvHY1Vv4TvvgCDsdDMqiuDeLizFJDJeskBWjeKDoE2cufK8TxiBq
mySRQNJoeOKnxTiDdf+Rx6m0iR6h/YeswegYwgghpM5KVrl6mSwF3+4yEovPM7a+9ArDQ5vl+WT8
SilNGzyW0KnTwe7+szs=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
cEnudSW1X71p0Xuq6jrXOxHnBku87IA0RA3zKqmeZHZM0r+9rEm5MSzX8RecnQ994yiqeyxbIH2l
fGEzUzr0ZzryS3fkf2LnJuB39f2YARW9eVCSiaeWaraZuY1l89T+h3vgdlurS/1LIraYLS1MyOXa
6F1LAcQp3W4OO4ctc3q1FRMZGldRS1biMsKwJ8Lxj8NEOm67UfgFrJNQAxbVXEfbWRWhKtwNxcTB
JbgC8j4EHkIA46mzoHloeBAL6KieplQUBjKXSSTb66rxglbFhWLy+mirROHcocu9J4ZbvTRYZEww
4lso1lqAllVLAoKYqa3WImZuSRoTbGDngBt9Lg==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
rOyI+x4PlmKcVSFoN3oKgSYpVlmYxc194Ej04il/YmBg10xopy4zmtu5sdCP/uGSNYcNGWeAiw01
mNf98KyNgTUFXruHCA38qjhhEIvl4vfWWn3W3mFRxrIuwmnreT6qTvgMaxIkCdVBDP7Iy7O6WmCf
3Va5X5hnCHhtXgX5UYniBHiLjmupv63B8XMAYDH2n6mQ3H0DF7mtb7psBafd0Z6+IWUbmzwMtKrf
ZrRJBGAhNT0i1KrEjEh/rWjN7Z7N32zQ+Pl1kc5gYCQIX5McfdTdqSaRVXZ/HF90ymS7/8d5LDyj
Er+ORdcjnOn6oAyY4PuUUl4OYUHv5k+RglTe5Q==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2023_11", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
bJa7kPSpDipzoJoQu1APEjc8vFLqBfQZK/grZvWijD7/FgMTerFCWLUY6n8DWeGdvjXvTeyrqCHE
2rP/H57wUqPC8tIJlGm6ZYQGjZ3TgYqLrJshDE5zYMTO//q0vuSraWvZP7A7SLuW6y7tFE/nplpx
L8gbYORx6j70okGUwnamCMS9yhFr7Z2QTJne1k4GNFGvy66URk3k5cBPl5j4/1yc4xGV+aWYl6L8
q8RorRU/CltObHKrji/jdiY1WtdGrkpRyCEFc+XNPazL9xSLLu5bz6XlvKwoks+8a5KYT/VFUovM
JbM0bpAXM8Z7rGaPuXjqXtZBg5praTZLu/WNcA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
PYKBDinOGc/kIVdFzXrz2wA4/QNFxLDrQfTWfR5TjYE6bm49vrZi0bawcr9HXp4OP1+XxPLB3oCP
oV5e/rYeDln531ebt8yEg27XCoSHEX4FU8oG8aBJ8fqgWayOnAMJt025WodOxuZXbhT1zPo7J3uh
6iO9Mv7RtYE2fZ1W+G8oN//FTOEJYPWlKYnt0cDeZrN3I4rHHptZHuu7l8T+df0PYea3x6U3Mvkl
ojZ+TwQtdu0NuYY5j3QNgx3+W2XYq1M773FAnEz/deW54EjE+jf1jjrBk2pl8SYxeKuutS15oPVF
eHdqXYVcJxoUY5JH8z04lITKEnZ4oq6sYS6dog==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
tl+2vFCWZ583gQGsVC7oopz2NCKBiJ9uOHYBGzJZheOHJMqI/ehNvo25l710eBx00tztXzM30AH6
ZhAJg+kJwE2jO0MV5fmG5dnwXmLqoGEJMBs7xwWxvYK7w/0z9M0AJKD7HnuC+IiLhNU/fIxyuE+I
+vWqp//RcfY0tMMp2I2J1yEW6GUahS1ve/4JchssZ7Xu7VthoSDWXMQWATbvsUsDzeSo2+Ruz8Kq
Dc05HqEU8NgBxDPPEKLCcdKLp4byglwj7iCAtCjsPy8P18qjgb2sycFjNgmaiNMMB51WqeD+hneG
hLOue9bqVdEojkrb3q4WbsGZKz0bAGsryxslOlYHP1b8vey3yI2ixA80wyERe8d3GRIeZiSxGykH
qWxsE6x/iyi8QRb5mXZPMApA+Fln8tYmn7+1rFCm8gF4gJWhr1PsSJqTi658symGrzT0Ghjvf2QL
SvvoaeNdy0pOsWs7jLBFndd4GiFA+9K6Y33sziLToU9EvvFokENIslod

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
oYiCujFRj1F3wKsGZlHR9niEtR9MLXEVAVfy+f/3xrmpW6Ye5a+fBCvm4TH+iRQefGHNdMPnzTNW
K/pEPAS9uMJjOdFiu+APT+LYrSRnEg4W0dX5buSDGM6LBWAuMseoTMjbJJoYDGLRckJgW43E30mX
ej4823nkbfwc+Ecbrup825qLyv8RTQLNHafvJA5lSapdqXwnlOIYRmcHn+sfAh5pGv9kW9aokcdh
ObR2XYxX99rYloyvz3x0pmjxD5ILW4SQMB1IUEuuyqX6eb5IQ+kZ41hjvsHIuQH29vzpCfV9Jqha
WC5yxxK1R+cleZSKD1H1gVzbTei8uFs/91Bgeg==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
urNc+S8AFPj+GVFdqJE5V7P8O6QI6MA3nkwYb8NKbYbVufnXKg6voJIRYYeYr7EOa8mrqirozWbY
Lln9SLWnkaAy2LvL/N6WahoQdCt++4RH+xe768XvSrVUFPrIwZRixqMLurc/tPov4i5P/ukZKl18
ZPZvXRzUNlvCZnMPcF+5QCQihqPbjcZ0YyGgWgX/ipTGG3sNqmylGN7qLa4Rgqu/mB5a2xVyu5Wc
911+/X3VVFx697WVaP5V0SbOzYN8R8+8B8kdznwixMA+f4lSbBXyRysVOSzYjo8bKEMqyKMVBQn9
xDmEuV0DvVWXdO7VPvWA1LuJFwS07OxeI2GCcQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
QcP7fsLZxaDrG29e9HQeXfu2TsKsdyW7Yc1vWct6lbmDEfXkWMU1fFWSPIjPzRc9UOnfEu0bRn+B
D+8MWokqes3WF7txljBmgUPiNGZ8arUU6ENa/IY/Wv7iaB/ZKM5PtdnFAkjDIrYyKFCTz/U6Yzwi
hBGGarK/wYQOLzeeKRewiPTiNUL7tztWuMZ1t1msxD951EeKrwjrjcXIIuf/TzrOGUOlWgjHlnrl
4Q/lfMAnRLBNTSWG+5wWewCE8jK2X/gJ5AV4p3x1WP3+JglbxpP39l3pzedXqciZPbuz2XlFnRPV
KByaUaAShzJ56p8+0HjWebibqQdieGNPiPWW0Q==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 59600)
`pragma protect data_block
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
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
