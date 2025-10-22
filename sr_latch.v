module sr_latch (S, R, Q, notQ);
	input S, R;
	output Q, notQ;
    assign Q = ~(R | notQ);
    assign notQ = ~(S | Q);
endmodule