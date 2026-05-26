module ripple_adder (
	input  logic  [15:0] a, 
    input  logic  [15:0] b,
	input  logic         cin,
	
	output logic  [15:0] s,
	output logic         cout
);

	/* TODO
		*
		* Insert code here to implement a ripple adder.
		* Your code should be completly combinational (don't use always_ff or always_latch).
		* Feel free to create sub-modules or other files. */
    logic c1, c2, c3;
    four_adder fa1(a[3:0], b[3:0], cin, s[3:0], c1);
    four_adder fa2(a[7:4], b[7:4], c1, s[7:4], c2);
    four_adder fa3(a[11:8], b[11:8], c2, s[11:8], c3);
    four_adder fa4(a[15:12], b[15:12], c3, s[15:12], cout);
endmodule