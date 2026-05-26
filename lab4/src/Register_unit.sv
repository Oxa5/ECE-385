module register_unit (
	input  logic        Clk, 
	input  logic        Reset_A,
	input  logic        Reset_B,
	input  logic        A_In,
	input  logic        Ld_A,
	input  logic        Ld_B, 
	input  logic        Shift_En,
	input  logic [7:0]  D, 
	input  logic [7:0]  S, 

	output logic        B_out, 
	output logic [7:0]  A,
	output logic [7:0]  B
);

logic A_out;

	reg_8 reg_A (
		.Clk            (Clk), 
		.Reset          (Reset_A),

		.Shift_In       (A_In), 
		.Load           (Ld_A), 
		.Shift_En       (Shift_En),
		.D              (D),

		.Shift_Out      (A_out),
		.Data_Out       (A)
	);

	reg_8 reg_B (
		.Clk            (Clk), 
		.Reset          (Reset_B),

		.Shift_In       (A_out), 
		.Load           (Ld_B), 
		.Shift_En       (Shift_En),
		.D              (S),

		.Shift_Out      (B_out),
		.Data_Out       (B)
	);


endmodule
