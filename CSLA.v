`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 06.02.2026 10:16:43
// Design Name:
// Module Name: CSLA
// Project Name:
// Target Devices:
// Tool Versions:
// Description:
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////



//================ HNG reversible full adder =================
module HNG(input A,B,Cin, output Sum,Cout);
assign Sum  = A ^ B ^ Cin;
assign Cout = (A & B) | (Cin & (A ^ B));
endmodule

//================ COG reversible multiplexer ================
module COG(input D0,D1,Sel, output Y);
assign Y = Sel ? D1 : D0;
endmodule

//================ RCA blocks ================================

module rca_2bit(input [1:0] A,B,input Cin, output [1:0] Sum, output Cout);
wire c1;
HNG h0(A[0],B[0],Cin,Sum[0],c1);
HNG h1(A[1],B[1],c1 ,Sum[1],Cout);
endmodule

module rca_3bit(input [2:0] A,B,input Cin, output [2:0] Sum, output Cout);
wire c1,c2;
HNG h0(A[0],B[0],Cin,Sum[0],c1);
HNG h1(A[1],B[1],c1 ,Sum[1],c2);
HNG h2(A[2],B[2],c2 ,Sum[2],Cout);
endmodule

module rca_4bit(input [3:0] A,B,input Cin, output [3:0] Sum, output Cout);
wire c1,c2,c3;
HNG h0(A[0],B[0],Cin,Sum[0],c1);
HNG h1(A[1],B[1],c1 ,Sum[1],c2);
HNG h2(A[2],B[2],c2 ,Sum[2],c3);
HNG h3(A[3],B[3],c3 ,Sum[3],Cout);
endmodule

module rca_5bit(input [4:0] A,B,input Cin, output [4:0] Sum, output Cout);
wire c1,c2,c3,c4;
HNG h0(A[0],B[0],Cin,Sum[0],c1);
HNG h1(A[1],B[1],c1 ,Sum[1],c2);
HNG h2(A[2],B[2],c2 ,Sum[2],c3);
HNG h3(A[3],B[3],c3 ,Sum[3],c4);
HNG h4(A[4],B[4],c4 ,Sum[4],Cout);
endmodule

//================ CSLA blocks ===============================

module csla_2bit(input [1:0] A,B,input Cin, output [1:0] Sum, output Cout);
wire [1:0] S0,S1; wire C0,C1;
rca_2bit r0(A,B,1'b0,S0,C0);
rca_2bit r1(A,B,1'b1,S1,C1);
COG m0(S0[0],S1[0],Cin,Sum[0]);
COG m1(S0[1],S1[1],Cin,Sum[1]);
COG m2(C0,C1,Cin,Cout);
endmodule

module csla_3bit(input [2:0] A,B,input Cin, output [2:0] Sum, output Cout);
wire [2:0] S0,S1; wire C0,C1;
rca_3bit r0(A,B,1'b0,S0,C0);
rca_3bit r1(A,B,1'b1,S1,C1);
COG m0(S0[0],S1[0],Cin,Sum[0]);
COG m1(S0[1],S1[1],Cin,Sum[1]);
COG m2(S0[2],S1[2],Cin,Sum[2]);
COG m3(C0,C1,Cin,Cout);
endmodule

module csla_4bit(input [3:0] A,B,input Cin, output [3:0] Sum, output Cout);
wire [3:0] S0,S1; wire C0,C1;
rca_4bit r0(A,B,1'b0,S0,C0);
rca_4bit r1(A,B,1'b1,S1,C1);
COG m0(S0[0],S1[0],Cin,Sum[0]);
COG m1(S0[1],S1[1],Cin,Sum[1]);
COG m2(S0[2],S1[2],Cin,Sum[2]);
COG m3(S0[3],S1[3],Cin,Sum[3]);
COG m4(C0,C1,Cin,Cout);
endmodule

module csla_5bit(input [4:0] A,B,input Cin, output [4:0] Sum, output Cout);
wire [4:0] S0,S1; wire C0,C1;
rca_5bit r0(A,B,1'b0,S0,C0);
rca_5bit r1(A,B,1'b1,S1,C1);
COG m0(S0[0],S1[0],Cin,Sum[0]);
COG m1(S0[1],S1[1],Cin,Sum[1]);
COG m2(S0[2],S1[2],Cin,Sum[2]);
COG m3(S0[3],S1[3],Cin,Sum[3]);
COG m4(S0[4],S1[4],Cin,Sum[4]);
COG m5(C0,C1,Cin,Cout);
endmodule

//================ 16-bit CSLA WITH CLOCK & RESET ============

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

rca_2bit  b1(A[1:0],   B[1:0],   Cin, Sum_i[1:0],   c1);
csla_2bit b2(A[3:2],   B[3:2],   c1,  Sum_i[3:2],   c2);
csla_3bit b3(A[6:4],   B[6:4],   c2,  Sum_i[6:4],   c3);
csla_4bit b4(A[10:7],  B[10:7],  c3,  Sum_i[10:7],  c4);
csla_5bit b5(A[15:11], B[15:11], c4,  Sum_i[15:11], Cout_i);

always @(posedge clk or posedge rst) begin
    if(rst) begin
        Sum  <= 0;
        Cout <= 0;
    end else begin
        Sum  <= Sum_i;
        Cout <= Cout_i;
    end
end

endmodule
