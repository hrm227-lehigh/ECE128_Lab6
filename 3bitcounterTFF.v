module tff ( input clk, input rstn, input t, output reg q);
 always @ (posedge clk) begin
    if  (!rstn)begin 
        q <= 0; 
    end
    else if  (t)begin
        q <= ~q; 
    end
    else begin
        q <= q; 
    end
end
endmodule


module Counters(clk, rstn, Q1,Q2,Q3);
 input clk;
 input rstn;
 output Q1;
 output Q2;
 output Q3;
 wire tt2;
 wire tt3;


 tff num_1n(.clk(clk),.rstn(rstn),.t(1'b1),.q(Q1));
 assign tt2 = Q1;
 tff num_2n(.clk(clk),.rstn(rstn),.t(tt2),.q(Q2));
 assign tt3 = Q2 & (Q1);
 tff num_3n(.clk(clk),.rstn(rstn),.t(tt3),.q(Q3));

endmodule