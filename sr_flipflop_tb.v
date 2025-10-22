module sr_flipflop_tb;
	reg S, R, clk;
	wire Q, notQ;
	sr_flipflop dut(.Q(Q), .notQ(notQ), .S(S), .R(R), .clk(clk));
	initial begin
		clk=0;
		forever #1 clk = ~clk;  
	end 
	initial begin 
		#10; S= 1; R= 0;
		#10; S= 0; R= 1; 
		#10; S= 0; R= 0; 
		#10; S= 1; R=1; 
		#10; $stop;
	end 
endmodule
