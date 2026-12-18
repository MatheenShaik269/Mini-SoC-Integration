`timescale 1ns/1ps
module alu
(
	input [1:0] a,
	input [1:0] b,
	input alu_sel,
	output reg [2:0] alu_out
);
always @(*)
begin
	case(alu_sel)
		1'b1:alu_out=a+b;
		1'b0:alu_out=a-b;
		default: ;
	endcase
end
endmodule
