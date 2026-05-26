`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/02/21 21:15:31
// Design Name: 
// Module Name: MUX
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


module MUX(
            input logic[3:0] cases,
            input logic [15:0] MDR_bus,
            input logic [15:0] MAR_bus,
            input logic[15:0] PC_bus,
            input logic [15:0] ALU_bus,
            
            output logic[15:0] data_bus
    );
    
    always_comb
    begin
        unique case (cases)
            4'b0001: 
                data_bus = MDR_bus;
            4'b0010: 
                data_bus = MAR_bus;
            4'b0100: 
                data_bus = PC_bus;
            4'b1000: 
                data_bus = ALU_bus;
            default:;
            
        endcase
    end
endmodule


module MUX_2(
            input logic cases,
            input logic [15:0] input_A,
            input logic [15:0] input_B,
            
            output logic[15:0] out
    );
    
    always_comb
    begin
        case (cases)
            1'b0: 
                out = input_A;
            1'b1: 
                out = input_B;
            default:
                out = 16'h0000;
        endcase
    end
endmodule


module MUX_4(
            input logic [1:0]cases,
            input logic [15:0] input_A,
            input logic [15:0] input_B,
            input logic [15:0] input_C,
            input logic [15:0] input_D,
            
            output logic[15:0] out
    );
    
    always_comb
    begin
        case (cases)
            2'b00: 
                out = input_A;
            2'b01: 
                out = input_B;
            2'b10: 
                out = input_C;
            2'b11: 
                out = input_D;
            default:
                out = 16'h0000;
        endcase
    end
endmodule