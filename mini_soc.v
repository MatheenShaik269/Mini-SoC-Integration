`timescale 1ns/1ps
module mini_soc
(
	input clk,
	input rst,
	input alu_sel,
	input mux_sel,
	output [2:0] mux_out
);

wire [3:0] count;

counter c_dut 
(
	.clk(clk),
	.rst(rst),
	.count(count)
);

wire [2:0] alu_out;

alu a_dut
(
	.a(count[3:2]),
	.b(count[1:0]),
	.alu_sel(alu_sel),
	.alu_out(alu_out)
);

mux2x1 m_dut
(
	.i0(count[3:2]),
	.i1(alu_out),
	.mux_sel(mux_sel),
	.mux_out(mux_out)
);
endmodule


