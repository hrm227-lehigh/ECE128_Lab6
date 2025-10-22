module sr_flipflop (clk, S, R, Q, notQ);
    input clk, S, R;
    output reg Q;
    output notQ;
    
    assign notQ = ~Q;
    
    always @(posedge clk) begin
		begin
            case ({S, R})
                2'b00: Q <= Q;
                2'b01: Q <= 1'b0;
                2'b10: Q <= 1'b1;
                2'b11: Q <= 1'bx; 
            endcase
        end
    end
    
endmodule