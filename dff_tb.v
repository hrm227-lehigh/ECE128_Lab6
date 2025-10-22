module dff_tb;
	reg clk, d, rstn;
	reg [2:0] delay;
	integer i;
	
	dff dut(.d(d), .rstn(rstn), .clk(clk), .q(q));
	
	always #1 clk = ~clk;
	
	initial begin
		clk <= 0;
		d <= 0;
		rstn <= 0;
		#15 d <= 1;
		#10 rstn <= 1;
		for(i = 0; i < 5; i=i+1) begin
			delay = $random;
			#(delay) d <= i;
		end
		#10 $stop;
	end
endmodule