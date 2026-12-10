`timescale 1ns / 1ps
// 16-bit hybrid reversible carry select adder (RCA + RBEC)
// Each carry select block computes the Cin = 0 result with a ripple carry adder,
// then a Reversible Binary Excess-1 Converter (RBEC) adds 1 to it for Cin = 1.
// Gates are modelled behaviorally; unused (garbage) outputs are left unconnected.

//================ Reversible gates ==========================

// Feynman (CNOT): P = A, Q = A ^ B
module FEYNMAN(input A,B, output P,Q);
assign P = A;
assign Q = A ^ B;
endmodule

// Peres: P = A, Q = A ^ B, R = (A & B) ^ C
module PERES(input A,B,C, output P,Q,R);
assign P = A;
assign Q = A ^ B;
assign R = (A & B) ^ C;
endmodule

// HNG used as a reversible full adder
module HNG(input A,B,Cin, output Sum,Cout);
assign Sum  = A ^ B ^ Cin;
assign Cout = (A & B) | (Cin & (A ^ B));
endmodule

// COG used as a reversible 2:1 multiplexer
module COG(input D0,D1,Sel, output Y);
assign Y = Sel ? D1 : D0;
endmodule

//================ Ripple carry adder ========================

module rca #(parameter N = 2) (input [N-1:0] A,B, input Cin,
                               output [N-1:0] Sum, output Cout);
wire [N:0] c;
assign c[0] = Cin;
assign Cout = c[N];
genvar i;
generate
    for (i = 0; i < N; i = i + 1) begin : fa
        HNG h(A[i], B[i], c[i], Sum[i], c[i+1]);
    end
endgenerate
endmodule

//================ RBEC: X = B + 1 ===========================
// W is the number of bits (block width + 1, to include the carry).

module rbec #(parameter W = 3) (input [W-1:0] B, output [W-1:0] X);
wire [W-1:1] c;   // c[i] = AND of B[i-1:0]

// Bit 0: Feynman with a constant 1 gives a copy of B[0] and its inverse
FEYNMAN f0(B[0], 1'b1, c[1], X[0]);

// Middle bits: Peres gives X[i] = c[i] ^ B[i] and c[i+1] = c[i] & B[i]
genvar i;
generate
    for (i = 1; i < W-1; i = i + 1) begin : pg
        PERES p(c[i], B[i], 1'b0, , X[i], c[i+1]);
    end
endgenerate

// Top bit: only the XOR is needed
FEYNMAN f1(c[W-1], B[W-1], , X[W-1]);
endmodule

//================ Hybrid CSLA block =========================

module csla_rbec #(parameter N = 2) (input [N-1:0] A,B, input Cin,
                                     output [N-1:0] Sum, output Cout);
wire [N-1:0] S0;
wire C0;
wire [N:0] X;     // {carry, sum} for Cin = 1

rca  #(N)   r0(A, B, 1'b0, S0, C0);
rbec #(N+1) e0({C0, S0}, X);

genvar i;
generate
    for (i = 0; i < N; i = i + 1) begin : mux
        COG m(S0[i], X[i], Cin, Sum[i]);
    end
endgenerate
COG mc(C0, X[N], Cin, Cout);
endmodule

//================ 16-bit top level ==========================
// Square-root structure: 2 (RCA) + 2 + 3 + 4 + 5 = 16 bits

module CSLA(
    input clk,
    input rst,
    input [15:0] A,B,
    input Cin,
    output reg [15:0] Sum,
    output reg Cout
);

wire [15:0] Sum_i;
wire Cout_i;
wire c1,c2,c3,c4;

rca       #(2) b1(A[1:0],   B[1:0],   Cin, Sum_i[1:0],   c1);
csla_rbec #(2) b2(A[3:2],   B[3:2],   c1,  Sum_i[3:2],   c2);
csla_rbec #(3) b3(A[6:4],   B[6:4],   c2,  Sum_i[6:4],   c3);
csla_rbec #(4) b4(A[10:7],  B[10:7],  c3,  Sum_i[10:7],  c4);
csla_rbec #(5) b5(A[15:11], B[15:11], c4,  Sum_i[15:11], Cout_i);

always @(posedge clk or posedge rst) begin
    if (rst) begin
        Sum  <= 0;
        Cout <= 0;
    end else begin
        Sum  <= Sum_i;
        Cout <= Cout_i;
    end
end

endmodule
