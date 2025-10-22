module T_FlipFlop_tb;

reg clk, rstn;
wire Q1,Q2,Q3;

Counters uut(.clk(clk),.rstn(rstn), .Q1(Q1), .Q2(Q2), .Q3(Q3));
always begin
    clk = 1'b1;
    #1;
    clk = 1'b0;
    #1;
end


initial begin
rstn = 0;
#10 rstn = 1;
#100; $stop;


end
endmodule