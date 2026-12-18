`timescale 1ns/1ps
module mux2x1
(
	input [1:0]i0,
	input [2:0]i1,
	input mux_sel,
	output reg [2:0] mux_out
);
always @(*)
begin
	case(mux_sel)
		1'b0:mux_out={1'b0,i0};
		1'b1:mux_out=i1;
		default :mux_out=3'bxxx ;
	endcase
end
endmodule
