//Two-always example for state machine

module control (
	input  logic Clk, 
	input  logic Reset_Load_Clear,
	input  logic Run,
	input  logic M,

	output logic Shift_En, 
	output logic ADD_EN,
	output logic SUB_EN,
	output logic Clear,
	output logic LD_B
);

// Declare signals curr_state, next_state of type enum
// with enum values of s_start, s_count0, ..., s_done as the state values
// Note that the length implies a max of 8 states, so you will need to bump this up for 8-bits
	enum logic [4:0] {
		s_start,  
		s_00,
		s_01,
		s_02,
		s_1, 
		s_2, 
		s_3, 
		s_4,
		s_5,
		s_6,
		s_7,
		s_8,
		s_1s, 
		s_2s, 
		s_3s, 
		s_4s,
		s_5s,
		s_6s,
		s_7s,
		s_8s,
		s_done
	} curr_state, next_state; 

	always_comb
	begin
           
		unique case (curr_state) 
			s_start: 
			begin
				 Clear=1'b0;
	             ADD_EN=1'b0;
	             SUB_EN=1'b0;
                 Shift_En=1'b0;
                 LD_B=1'b0;
			end
			
			s_00: 
			begin
				 Clear=1'b1;
	             ADD_EN=1'b0;
	             SUB_EN=1'b0;
                 Shift_En=1'b0;
                 LD_B=1'b1;
			end
			
			s_01: 
			begin
				 Clear=1'b1;
	             ADD_EN=1'b0;
	             SUB_EN=1'b0;
                 Shift_En=1'b0;
                 LD_B=1'b0;
			end
			
			s_02: 
			begin
				 Clear=1'b1;
	             ADD_EN=1'b0;
	             SUB_EN=1'b0;
                 Shift_En=1'b0;
                 LD_B=1'b0;
			end
			
			s_1: 
			begin
				 Clear=1'b0;
	             ADD_EN=M;
	             SUB_EN=1'b0;
                 Shift_En=1'b0;
                 LD_B=1'b0;
			end
			
			s_2: 
			begin
				 Clear=1'b0;
	             ADD_EN=M;
	             SUB_EN=1'b0;
                 Shift_En=1'b0;
                 LD_B=1'b0;
			end
			
			s_3: 
			begin
				 Clear=1'b0;
	             ADD_EN=M;
	             SUB_EN=1'b0;
                 Shift_En=1'b0;
                 LD_B=1'b0;
			end
			
			s_4: 
			begin
				 Clear=1'b0;
	             ADD_EN=M;
	             SUB_EN=1'b0;
                 Shift_En=1'b0;
                 LD_B=1'b0;
			end
			
			s_5: 
			begin
				 Clear=1'b0;
	             ADD_EN=M;
	             SUB_EN=1'b0;
                 Shift_En=1'b0;
                 LD_B=1'b0;
			end
			
			s_6: 
			begin
				 Clear=1'b0;
	             ADD_EN=M;
	             SUB_EN=1'b0;
                 Shift_En=1'b0;
                 LD_B=1'b0;
			end
			
			s_7: 
			begin
				 Clear=1'b0;
	             ADD_EN=M;
	             SUB_EN=1'b0;
                 Shift_En=1'b0;
                 LD_B=1'b0;
			end
			
			s_8: 
			begin
				 Clear=1'b0;
	             ADD_EN=1'b0;
	             SUB_EN=(M)? 1'b1:1'b0;
                 Shift_En=1'b0;
                 LD_B=1'b0;
			end

			s_done: 
			begin
				 Clear=1'b0;
	             ADD_EN=1'b0;
	             SUB_EN=1'b0;
                 Shift_En=1'b0;
                 LD_B=1'b0;
			end

			default:  //default case, can also have default assignments for Ld_A and Ld_B before case
			begin 
			     Clear=1'b0;
	             ADD_EN=1'b0;
	             SUB_EN=1'b0;
                 Shift_En=1'b1;
                 LD_B=1'b0;
			end
		endcase
	end

// Assign outputs based on state
	always_comb
	begin

		next_state  = curr_state;	//required because I haven't enumerated all possibilities below. Synthesis would infer latch without this
		unique case (curr_state) 

			s_start :    
			begin
				if (Run) 
				begin
					next_state = s_02;
				end
			end

			s_00 :    next_state = s_01;
			s_01 :    next_state = s_start;
			s_02 :    next_state = s_1;
			s_1 :     next_state = s_1s;
			s_1s :     next_state = s_2;
			s_2 :     next_state = s_2s;
			s_2s :     next_state = s_3;
			s_3 :     next_state = s_3s;
			s_3s :     next_state = s_4;
			s_4 :     next_state = s_4s;
			s_4s :     next_state = s_5;
			s_5 :     next_state = s_5s;
			s_5s :     next_state = s_6;
			s_6 :     next_state = s_6s;
			s_6s :     next_state = s_7;
			s_7 :     next_state = s_7s;
			s_7s :     next_state = s_8;
			s_8 :     next_state = s_8s;
			s_8s :     next_state = s_done;
			s_done :    
			begin
				if (~Run) 
				begin
					next_state = s_start;
				end
			end
					
		endcase
	end



	//updates flip flop, current state is the only one
	always_ff @(posedge Clk or posedge Reset_Load_Clear)  
	begin
		if (Reset_Load_Clear)
		begin
			curr_state <= s_00;
		end
		else 
		begin
			curr_state <= next_state;
		end
	end

endmodule
