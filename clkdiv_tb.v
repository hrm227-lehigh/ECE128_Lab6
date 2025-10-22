module clkdiv_tb;

reg clkin;
wire clkout;

clkdiv uut(clkin, clkout);
initial begin
	clkin = 0;
	forever #10 clkin = ~clkin;
end

endmodule