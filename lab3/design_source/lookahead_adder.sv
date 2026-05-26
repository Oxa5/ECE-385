module lookahead_adder (
	input  logic  [15:0] a, 
    input  logic  [15:0] b,
	input  logic         cin,
	
	output logic  [15:0] s,
	output logic         cout
);

	/* TODO
		*
		* Insert code here to implement a CLA adder.
		* Your code should be completly combinational (don't use always_ff or always_latch).
		* Feel free to create sub-modules or other files. */
	logic p0, p1, p2, p3, g0, g1, g2, g3, c1, c2, c3;
	
	CLA_helper cla0(a[3:0], b[3:0], cin, s[3:0], g0, p0);
    assign c1 = (cin & p0) | g0;
    CLA_helper cla1(a[7:4], b[7:4], c1, s[7:4], g1, p1);
    assign c2 = (cin & p0 & p1) | (g0 & p1) | g1;
    CLA_helper cla2(a[11:8], b[11:8], c2, s[11:8], g2, p2);
    assign c3 = (cin & p0 & p1 & p2) | (g0 & p1 & p2) | (g1 & p2) | g2;
    CLA_helper cla3(a[15:12], b[15:12], c3, s[15:12], g3, p3);
    assign cout = (cin & p0 & p1 & p2 & p3) | (g0 & p1 & p2 & p3) | (g1 & p2 & p3) | (g2 & p3) | g3;


endmodule
