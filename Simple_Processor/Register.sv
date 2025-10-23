module Register (
	input logic [8:0] D,
	input logic CLK, RST,EN,
	output logic [8:0] Q
);
	D_flipflop FF0 ( .d(D[0]), .clk(CLK), .rst(RST), .q(Q[0]), .EN(EN) );
	D_flipflop FF1 ( .d(D[1]), .clk(CLK), .rst(RST), .q(Q[1]), .EN(EN) );
	D_flipflop FF2 ( .d(D[2]), .clk(CLK), .rst(RST), .q(Q[2]), .EN(EN) );
	D_flipflop FF3 ( .d(D[3]), .clk(CLK), .rst(RST), .q(Q[3]), .EN(EN) );
	D_flipflop FF4 ( .d(D[4]), .clk(CLK), .rst(RST), .q(Q[4]), .EN(EN) );
	D_flipflop FF5 ( .d(D[5]), .clk(CLK), .rst(RST), .q(Q[5]), .EN(EN) );
	D_flipflop FF6 ( .d(D[6]), .clk(CLK), .rst(RST), .q(Q[6]), .EN(EN) );
	D_flipflop FF7 ( .d(D[7]), .clk(CLK), .rst(RST), .q(Q[7]), .EN(EN) );
	D_flipflop FF8 ( .d(D[8]), .clk(CLK), .rst(RST), .q(Q[8]), .EN(EN) );
endmodule



module counter_5_bits (
	input logic CLk, Reset, 
	output logic [4:0] counter
);

	logic [4:0] Q_n;
	D_flipflop count0 (.d(~Q_n[0]), .clk(CLk), .rst(Reset), .EN(1), .q(Q_n[0]) );
	D_flipflop count1 (.d(~Q_n[1]), .clk(~Q_n[0]), .rst(Reset), .EN(1), .q(Q_n[1]) );
	D_flipflop count2 (.d(~Q_n[2]), .clk(~Q_n[1]), .rst(Reset), .EN(1), .q(Q_n[2]) );
	D_flipflop count3 (.d(~Q_n[3]), .clk(~Q_n[2]), .rst(Reset), .EN(1), .q(Q_n[3]) );
	D_flipflop count4 (.d(~Q_n[4]), .clk(~Q_n[3]), .rst(Reset), .EN(1), .q(Q_n[4]) );
	
	assign counter = Q_n;
endmodule 


module D_flipflop (
	input logic d, clk, rst, EN,
	output logic q
);

	always_ff @(posedge clk or negedge rst) begin 
		if(!rst) begin
			q <= 1'b0;
		end else if (EN) begin 
			q <= d;
		end
	end

endmodule