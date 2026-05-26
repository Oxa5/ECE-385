`timescale 1ns / 1ps


module FA9(
            input logic[7:0] A,
            input logic[7:0] S,
            input logic Cin,
            output logic[8:0] s,
            output logic Cout

    );
    logic c1,c2,c3;
    logic[8:0] B;
    
    assign B = ({S[7],S}^{8{Cin}});
    four_adder FA1(A[3:0], B[3:0], Cin, s[3:0], c1);
    four_adder FA2(A[7:4], B[7:4], c1, s[7:4], c2);
    full_adder FA3(A[7], B[7], c2, s[8], Cout);
    
endmodule
