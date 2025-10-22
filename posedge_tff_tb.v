module tff_tb;

reg clk, rstn, t;
wire q;

tff uut(.clk(clk), .rstn(rstn), .t(t), .q(q));
always begin
    clk = 1'b1;
    #1;
    clk = 1'b0;
    #1;
end


initial begin
	rstn = 1'b0; t = 1'b0;
	#10 t = 1'b1;
	#10 rstn = 1'b1;
	#10 t = 1'b0;
	#10 t = 1'b1;
	#10 t = 1'b0; //rstn = 0;
	#10 t = 1'b1;
	#10 $stop;


end
endmodule