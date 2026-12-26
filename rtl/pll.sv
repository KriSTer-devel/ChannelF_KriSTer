`timescale 1ns / 1ps
// Fixed Xilinx UltraScale+ MMCME4_ADV PLL for Fairchild Channel F:
// VCO = 50MHz * 20.625 / 1 = 1031.250 MHz
// mmcm_clk0 = 1031.250 / 36 = 28.6458 MHz -> /8 = 3.5807 MHz (target 3.579545 MHz, +0.033%)
/* verilator lint_off UNUSEDSIGNAL */
module pll (
	input  wire        refclk,
	input  wire        rst,
	output wire        outclk_0,
	output wire        outclk_1,
	output wire        outclk_2,
	output wire        outclk_3,
	output wire        outclk_4,
	output wire        outclk_5,
	output wire        locked,
	input  wire [63:0] reconfig_to_pll,
	output wire [63:0] reconfig_from_pll
);
	assign reconfig_from_pll = 64'd0;
	wire mmcm_clk0;
	kv260_pll_mmcm #(
		.CLKIN_PERIOD_NS (20.000),
		.MULT_F          (20.625),
		.DIVCLK_DIVIDE   (1),
		.CLK0_DIVIDE_F   (36.000),
		.CLK1_DIVIDE     (22),
		.CLK2_DIVIDE     (19),
		.CLK3_DIVIDE     (103),
		.CLK4_DIVIDE     (36),
		.CLK5_DIVIDE     (36)
	) u_mmcm (
		.refclk(refclk), .rst(rst), .outclk_0(mmcm_clk0), .outclk_1(outclk_1),
		.outclk_2(outclk_2), .outclk_3(outclk_3), .outclk_4(outclk_4), .outclk_5(outclk_5), .locked(locked)
	);
	reg [2:0] div8_cnt = 3'd0;
	always @(posedge mmcm_clk0) div8_cnt <= div8_cnt + 3'd1;
`ifdef SYNTHESIS
	BUFG u_bufg_clk0 (.I(div8_cnt[2]), .O(outclk_0));
`else
	assign outclk_0 = div8_cnt[2];
`endif
endmodule
module pll2 (
	input  wire        refclk,
	input  wire        rst,
	output wire        outclk_0,
	output wire        outclk_1,
	output wire        locked,
	input  wire [63:0] reconfig_to_pll,
	output wire [63:0] reconfig_from_pll
);
	assign reconfig_from_pll = 64'd0;
	kv260_pll_mmcm #(
		.CLKIN_PERIOD_NS (20.000),
		.MULT_F          (29.000),
		.DIVCLK_DIVIDE   (1),
		.CLK0_DIVIDE_F   (27.000),
		.CLK1_DIVIDE     (27),
		.CLK2_DIVIDE     (27),
		.CLK3_DIVIDE     (27),
		.CLK4_DIVIDE     (27),
		.CLK5_DIVIDE     (27)
	) u_mmcm (
		.refclk(refclk), .rst(rst), .outclk_0(outclk_0), .outclk_1(outclk_1),
		.outclk_2(), .outclk_3(), .outclk_4(), .outclk_5(), .locked(locked)
	);
endmodule
module pll_cfg (
	input wire mgmt_clk, input wire mgmt_reset, output wire mgmt_waitrequest,
	input wire mgmt_read, input wire mgmt_write, output wire [31:0] mgmt_readdata,
	input wire [5:0] mgmt_address, input wire [31:0] mgmt_writedata,
	output wire [63:0] reconfig_to_pll, input wire [63:0] reconfig_from_pll
);
	assign mgmt_waitrequest = 1'b0; assign mgmt_readdata = 32'd0; assign reconfig_to_pll = 64'd0;
endmodule
/* verilator lint_on UNUSEDSIGNAL */
