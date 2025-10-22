module clkdiv(clkin, clkout);

input clkin;
output reg clkout = 1'b0;

reg[1:0] counter = 2'd0;

always @(posedge clkin) begin
	counter <= counter + 1;
	if (counter == 2'b01) begin
		clkout <= ~clkout; // Toggle the output clock
		counter <= 0;
	end
 end

endmodule