`timescale 1ns / 1ps
// Self-checking testbench for the 16-bit CSLA

module tb_CSLA;
reg clk = 0, rst = 1, Cin = 0;
reg [15:0] A = 0, B = 0;
wire [15:0] Sum;
wire Cout;
integer i, errors = 0;

CSLA dut(.clk(clk), .rst(rst), .A(A), .B(B), .Cin(Cin), .Sum(Sum), .Cout(Cout));

always #5 clk = ~clk;

task check(input [15:0] a, input [15:0] b, input c);
    reg [16:0] expected;
    begin
        @(negedge clk);
        A = a; B = b; Cin = c;
        expected = a + b + c;
        @(posedge clk); #1;
        if ({Cout, Sum} !== expected) begin
            errors = errors + 1;
            $display("FAIL: %h + %h + %b = %h, expected %h", a, b, c, {Cout, Sum}, expected);
        end
    end
endtask

initial begin
    repeat (2) @(negedge clk);
    rst = 0;

    // corner cases
    check(16'h0000, 16'h0000, 0);
    check(16'h0000, 16'h0000, 1);
    check(16'hFFFF, 16'h0001, 0);
    check(16'hFFFF, 16'hFFFF, 1);
    check(16'hAAAA, 16'h5555, 1);
    check(16'h7FFF, 16'h0001, 0);

    // random vectors
    for (i = 0; i < 10000; i = i + 1)
        check($random, $random, $random);

    if (errors == 0) $display("PASS: all 10006 tests passed");
    else             $display("%0d tests FAILED", errors);
    $finish;
end
endmodule
