module Controller (
	input logic clk, Resetn, Run,
	input logic [8:0] IR,
	output logic IRin, Gin, AddSub, Ain, Done, 
	output logic [7:0] Rin,
	output logic [3:0] Select_mux
);
	logic [7:0] Rx, Ry;
	Decoder3to8 RegX ( .in(IR[5:3]), .Y(Rx) );
	Decoder3to8 RegY ( .in(IR[2:0]), .Y(Ry) );
	
	
	typedef enum bit [3:0] {
		IDLE, MV, MVI, ADD1, ADD2, SUB1, SUB2, OUT, DECODE 
	} state_t;
	
	state_t current_state, next_state;
	
	always_ff @(posedge clk or negedge Resetn) begin
		if(!Resetn) begin 
			current_state <= IDLE;
		end else begin 
			current_state <= next_state;
		end 
	end
	
	always_comb begin 
		IRin = 1'b0;
		Gin = 1'b0;
		AddSub = 1'b0;
		Ain = 1'b0;
		Done = 1'b0;
		Rin = 8'b0;
		Select_mux = 4'b0000;
		next_state = current_state;
		
		
		case (current_state) 
			IDLE: begin
					if(Run) begin 
						IRin = 1'b1;	
						next_state = DECODE;
					end else begin
						IRin = 1'b0;
						next_state = IDLE;
					end
 			end
			
			
			DECODE: begin 
						case(IR[8:6]) 
							3'b000: next_state = MV;
							3'b001: next_state = MVI;
							3'b010: next_state = ADD1;
							3'b011: next_state = SUB1;
							default: next_state = IDLE;
						endcase
			end

			MV: begin 
				Select_mux = {1'b0, IR[2:0]}; 
				Rin = Rx; 
				next_state = IDLE;
			end
			
			MVI: begin
				Select_mux = 4'b1000;
				Rin = Rx;
				next_state = IDLE;
			end 
			
			ADD1: begin 
				Select_mux = {1'b0, IR[5:3]};
				Ain = 1'b1;
				next_state = ADD2;
			end
			
			ADD2: begin 
				Select_mux = {1'b0, IR[2:0]};
				AddSub = 1'b0;
				Gin = 1'b1;
				next_state = OUT;
			end 
			
			SUB1: begin 
				Select_mux = {1'b0, IR[5:3]};
				Ain = 1'b1;
				next_state = SUB2;
			end
			
			SUB2: begin 
				Select_mux = {1'b0, IR[2:0]};
				AddSub = 1'b1;
				Gin = 1'b1; 
				next_state = OUT;
			end
			
			OUT: begin 
				Select_mux = 4'b1001;
				Rin = Rx; 
				next_state = IDLE;
				Done = 1'b1;
			end 
		endcase 
	end 
endmodule



module Decoder3to8 (	
	input logic [2:0] in,
	output logic [7:0] Y
);
	always_comb begin
        Y = 8'b00000000;      
        case (in)
            3'b000: Y = 8'b00000001;
            3'b001: Y = 8'b00000010;
            3'b010: Y = 8'b00000100;
            3'b011: Y = 8'b00001000;
            3'b100: Y = 8'b00010000;
            3'b101: Y = 8'b00100000;
            3'b110: Y = 8'b01000000;
            3'b111: Y = 8'b10000000;
            default: Y = 8'b00000000; // not strictly needed with 3-bit input
        endcase
    end
endmodule 
	