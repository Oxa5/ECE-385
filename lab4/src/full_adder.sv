`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/02/08 14:45:53
// Design Name: 
// Module Name: full_adder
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


module full_adder(
    input logic A,
    input logic B,
    input logic Cin,
    
    output logic s,
    output logic Cout
    );
    
    assign s=A ^ B ^ Cin;
    assign Cout=(A & B) | (A & Cin) | (B & Cin);
              
endmodule

module four_adder(
    input logic [3:0]A,
    input logic [3:0]B,
    input logic Cin,
    
    output logic [3:0]s,
    output logic Cout
    );
    
    logic c1, c2, c3;
    full_adder fa1(A[0], B[0], Cin, s[0], c1);
    full_adder fa2(A[1], B[1], c1, s[1], c2);
    full_adder fa3(A[2], B[2], c2, s[2], c3);
    full_adder fa4(A[3], B[3], c3, s[3], Cout);
endmodule
