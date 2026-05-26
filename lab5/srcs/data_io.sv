`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/02/21 21:15:04
// Design Name: 
// Module Name: data_io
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


module data_stream(
        input logic clk,
        input logic reset,
        
        input logic ld_mar,
        input logic ld_mdr, 
        input logic ld_ir, 
        input logic ld_ben, 
        input logic ld_cc, 
        input logic ld_reg, 
        input logic ld_pc, 
        input logic ld_led,
        
        input logic gate_pc,
        input logic gate_mdr,
        input logic gate_alu, 
        input logic gate_marmux,
        
        input logic [1:0] pcmux,
        input logic       drmux,
        input logic       sr1mux,
        input logic       sr2mux,
        input logic       addr1mux,
        input logic [1:0] addr2mux,
        input logic [1:0] aluk,
        input logic       mio_en,
        input logic [15:0] mdr_in,
        
        output logic [15:0] led_o,
        output logic [15:0] hex_display_debug,
        output logic [15:0] mar,
        output logic [15:0] mdr,
        output logic [15:0] ir,
        output logic [15:0] pc,        
        output logic ben
    );
//declaring necessary variables...
    logic [15:0] PC_val, BUS, MDR_val;
    //logic [15:0] addr1, addr2, adder_out;
    logic [15:0] PC_update;
    assign pc =0;
//creating MUXs...
    MUX dasdasda(.cases({gate_alu, gate_pc, gate_marmux, gate_mdr}), .MDR_bus(mdr), .MAR_bus(16'h0000), .PC_bus(pc), .ALU_bus(16'h0000), .data_bus(BUS));
    MUX_4 PC_MUX(.cases(pcmux), .input_A(PC_update), .input_B(BUS), .input_C(16'h0000), .input_D(16'h0000), .out(PC_val));
    MUX_2 MDR_MUX(.cases(mio_en), .input_A(BUS), .input_B(mdr_in), .out(MDR_val));
    
//creating registers...
    load_reg #(.DATA_WIDTH(16)) MAR_Reg(.clk(clk), .reset(reset), .load(ld_mar), .data_i(BUS), .data_q(mar));
    load_reg #(.DATA_WIDTH(16)) MDR_Reg(.clk(clk), .reset(reset), .load(ld_mdr), .data_i(MDR_val), .data_q(mdr));
    load_reg #(.DATA_WIDTH(16)) IR_Reg(.clk(clk), .reset(reset), .load(ld_ir), .data_i(BUS), .data_q(ir));
    load_reg #(.DATA_WIDTH(16)) PC_Reg(.clk(clk), .reset(reset), .load(ld_pc), .data_i(PC_val), .data_q(pc));
    load_reg #(.DATA_WIDTH(16)) LED_Reg(.clk(clk), .reset(reset), .load(ld_led), .data_i(ir), .data_q(led_o));
    load_reg #(.DATA_WIDTH(16)) LED_Reg_dubug(.clk(clk), .reset(reset), .load(ld_led), .data_i(pc),  .data_q(hex_display_debug));

//updating PC...
    always_comb
    begin
            PC_update = pc+1;    
    end
endmodule
