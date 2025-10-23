module CPU (
	input logic clk_n, rst_n, Run_n, Mclk,
	output logic Done, Cout,
	output logic [7:0] Rin,
	output logic [8:0] opcode, Bus, wire_0, wire_1, wire_2, wire_3, wire_4, wire_5, wire_6, wire_7, wire_8, wire_9, ADDSUB_RESULT,
	output logic [8:0] DATAOUT
);
	//logic [7:0] Rin;
	logic Ain, Addsub, Gin; 
	logic IRin;
	//logic [8:0] opcode, Bus, wire_0, wire_1, wire_2, wire_3, wire_4, wire_5, wire_6, wire_7, wire_8, wire_9, ADDSUB_RESULT;
	logic [3:0] Select_input;
	logic [4:0] address;
	 
	Register IR (.D(DATAOUT), .CLK(clk_n), .RST(rst_n), .EN(IRin), .Q(opcode) );
	
	Register R0 (.D(Bus), .CLK(clk_n), .RST(rst_n), .EN(Rin[0]), .Q(wire_0) );
	Register R1 (.D(Bus), .CLK(clk_n), .RST(rst_n), .EN(Rin[1]), .Q(wire_1) );
	Register R2 (.D(Bus), .CLK(clk_n), .RST(rst_n), .EN(Rin[2]), .Q(wire_2) );
	Register R3 (.D(Bus), .CLK(clk_n), .RST(rst_n), .EN(Rin[3]), .Q(wire_3) );
	Register R4 (.D(Bus), .CLK(clk_n), .RST(rst_n), .EN(Rin[4]), .Q(wire_4) );
	Register R5 (.D(Bus), .CLK(clk_n), .RST(rst_n), .EN(Rin[5]), .Q(wire_5) );
	Register R6 (.D(Bus), .CLK(clk_n), .RST(rst_n), .EN(Rin[6]), .Q(wire_6) );
	Register R7 (.D(Bus), .CLK(clk_n), .RST(rst_n), .EN(Rin[7]), .Q(wire_7) );
	

	
	Muxtiplexer Mux (.M0(wire_0), .M1(wire_1), .M2(wire_2), .M3(wire_3), .M4(wire_4), .M5(wire_5), 
						  .M6(wire_6), .M7(wire_7), .M8(DATAOUT), .M9(ADDSUB_RESULT), .M10(9'b0), .M11(9'b0), 
						  .M12(9'b0), .M13(9'b0), .M14(9'b0), .M15(9'b0),
						  .Sel(Select_input), .OUT(Bus) );  

					
	
		
						 
	Controller control (.clk(clk_n), .Resetn(rst_n), .Run(Run_n), .IR(opcode), 
							  .IRin(IRin), .Gin(Gin), .AddSub(Addsub), .Ain(Ain), .Done(Done), 
							  .Rin(Rin), .Select_mux(Select_input) );


	
	Register regA (.D(Bus), .CLK(clk_n), .RST(rst_n), .EN(Ain), .Q(wire_8) );
	ALU alu(.a(wire_8), .b(Bus), .Cin(Addsub), 
			  .S(wire_9), .Cout(Cout) );
	
	Register regG (.D(wire_9), .CLK(clk_n), .RST(rst_n), .EN(Gin), .Q(ADDSUB_RESULT) );
	
	
	counter_5_bits counter_5(.CLk(Mclk), .Reset(rst_n), .counter(address) );
	ROM rom(.CLK(Mclk), .ADDRESS(address), .DATAOUT(DATAOUT) );
	
	
endmodule