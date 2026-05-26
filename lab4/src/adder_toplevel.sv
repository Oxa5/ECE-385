//Top level for ECE 385 adders lab
//modified for Spring 2024

//Note: lowest 2 HEX digits will reflect lower 8 bits of switch input
//Upper 4 HEX digits will reflect value in the accumulator


module adder_toplevel   (
	input  logic 		Clk, 
	input  logic		Reset_Load_Clear, 
	input  logic 		Run,
	input  logic [7:0]  S,

	output logic 		Xval,
	output logic [7:0]  Aval,
	output logic [7:0]  Bval,
	output logic [7:0]  hex_seg,
	output logic [3:0]  hex_grid
);
    
    logic Run_t;
    logic Reset_t;
    logic LD_B;
    logic ADD;
    logic SUB;
    logic [7:0]SW;
    logic [7:0]S_adder;
    logic [7:0] A,B;
    logic Clear;

    logic shift_en;
    logic cout;
    logic M;
    logic [8:0] s;

    assign S_adder = (SUB | ADD) ? SW : 8'h0;
    assign Aval = A;
    assign Bval = B;
    
    always_ff @ (posedge Clk)
    begin
        if(Clear)
                Xval<=0;
         else
              if(SUB | ADD)
                        Xval <= s[8];
               else
                        Xval <= Xval;
                        
    end
    
    control run_once ( 
                        .Clk (Clk), 
                        .Reset_Load_Clear (Reset_t), 
                        .Run (Run_t), 
                        .M (M),
                        .Shift_En (shift_en), 
                        .ADD_EN (ADD), 
                        .SUB_EN (SUB),
                        .Clear (Clear), 
                        .LD_B (LD_B)
                            );
                            
    register_unit reg_unit (
							 .Clk (Clk),
                             .Reset_A (Reset_t|Clear), // control by reset and automatically reset
							 .Reset_B (1'b0),
							 .A_In (Xval),
                             .Ld_A (ADD | SUB), 
                             .Ld_B (LD_B),
                             .Shift_En (shift_en),
                             .D (s[7:0]),
                             .S (SW),
                             .B_out (M),
                             .A (A),
                             .B (B) 
                           );
     
      FA9 FA (
                       .A (A),
                       .S (S_adder),
                       .Cin (SUB),
                       .s (s),
                       .Cout (cout)
                     );
                    
      sync_debounce b[1:0](Clk, {Reset_Load_Clear, Run}, {Reset_t, Run_t});
      sync_debounce sw[7:0](Clk, S, SW);

      hex_driver Hex (
			           .clk(Clk),
			           .reset(Reset_Load_Clear),
			           .in({Aval[7:4], Aval[3:0],Bval[7:4], Bval[3:0]}),
			           .hex_seg(hex_seg),
			           .hex_grid(hex_grid)
		);

endmodule