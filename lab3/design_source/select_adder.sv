module select_adder (
	input  logic  [15:0] a, 
    input  logic  [15:0] b,
	input  logic         cin,
	
	output logic  [15:0] s,
	output logic         cout
);

	/* TODO
		*
		* Insert code here to implement a CSA adder.
		* Your code should be completly combinational (don't use always_ff or always_latch).
		* Feel free to create sub-modules or other files. */
    logic c0, c1, c2, c10, c11, c20, c21, c30, c31;
    logic [11:0]temp_s0, temp_s1; 
    
    four_adder fa0(a[3:0], b[3:0], cin, s[3:0], c0);
    
    four_adder fa00(a[7:4], b[7:4], 0, temp_s0[3:0], c00);
    four_adder fa01(a[7:4], b[7:4], 1, temp_s1[3:0], c01);
    four_adder fa10(a[11:8], b[11:8], 0, temp_s0[7:4], c10);
    four_adder fa11(a[11:8], b[11:8], 1, temp_s1[7:4], c11);
    four_adder fa20(a[15:12], b[15:12], 0, temp_s0[11:8], c20);
    four_adder fa21(a[15:12], b[15:12], 1, temp_s1[11:8], c21);
    
    always_comb
    begin
        if (c0 == 1)
        begin
            s[7:4] = temp_s1[3:0];
            c1 = c01;
        end
        else
        begin
            s[7:4] = temp_s0[3:0];
            c1 = c00;
        end
        
        if (c1 == 1)
        begin
            s[11:8] = temp_s1[7:4];
            c2 = c11;
        end
        else
        begin
            s[11:8] = temp_s0[7:4];
            c2 = c10;
        end
        if (c2 == 1)
        begin
            s[15:12] = temp_s1[11:8];
            cout = c21;
        end
        else
        begin
            s[15:12] = temp_s0[11:8];
            cout = c20;
        end
    end
endmodule
