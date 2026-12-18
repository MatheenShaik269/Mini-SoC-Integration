
`timescale 1ns/1ps

module mini_soc_tb;

reg clk;
reg rst;
reg alu_sel;
reg mux_sel;

wire [2:0] mux_out;

// DUT instantiation
mini_soc dut
(
    .clk(clk),
    .rst(rst),
    .alu_sel(alu_sel),
    .mux_sel(mux_sel),
    .mux_out(mux_out)
);

// Clock generation: 10ns period
always #5 clk = ~clk;

initial
begin
    $dumpfile("dump.vcd");
    $dumpvars(0, mini_soc_tb);
    $monitor("Time=%0t | ALU_SEL=%b | MUX_SEL=%b | MUX_OUT=%b",
         $time, alu_sel, mux_sel, mux_out);

    // Initialize signals
    clk = 0;
    rst = 1;
    alu_sel = 0;
    mux_sel = 0;

    // Apply reset
    #10;
    rst = 0;

    // Test MUX selecting counter upper bits
    #20;
    mux_sel = 0;

    // Test ALU addition
    alu_sel = 1;
    mux_sel = 1;

    #40;

    // Test ALU subtraction
    alu_sel = 0;
    mux_sel = 1;

    #40;

    // Test MUX selecting counter upper bits again
    mux_sel = 0;

    #30;

    $display("Simulation completed");
    $finish;
end

endmodule

