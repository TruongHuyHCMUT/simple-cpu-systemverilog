	module ALU (
		input logic [8:0] a, b,
		input logic Cin,
		output logic [8:0] S,
		output logic Cout
);

	wire [7:0] connection__;
	FUllAdder FA0 (.A(a[0]), .B(b[0]), .Cin(Cin), .Cout(connection__[0]), .S(S[0]) ) ;
	FUllAdder FA1 (.A(a[1]), .B(b[1]), .Cin(connection__[0]), .Cout(connection__[1]), .S(S[1]) ) ;
	FUllAdder FA2 (.A(a[2]), .B(b[2]), .Cin(connection__[1]), .Cout(connection__[2]), .S(S[2]) ) ;
	FUllAdder FA3 (.A(a[3]), .B(b[3]), .Cin(connection__[2]), .Cout(connection__[3]), .S(S[3]) ) ;
	FUllAdder FA4 (.A(a[4]), .B(b[4]), .Cin(connection__[3]), .Cout(connection__[4]), .S(S[4]) ) ;
	FUllAdder FA5 (.A(a[5]), .B(b[5]), .Cin(connection__[4]), .Cout(connection__[5]), .S(S[5]) ) ;
	FUllAdder FA6 (.A(a[6]), .B(b[6]), .Cin(connection__[5]), .Cout(connection__[6]), .S(S[6]) ) ;
	FUllAdder FA7 (.A(a[7]), .B(b[7]), .Cin(connection__[6]), .Cout(connection__[7]), .S(S[7]) ) ;
	FUllAdder FA8 (.A(a[8]), .B(b[8]), .Cin(connection__[7]), .Cout(Cout), .S(S[8]) ) ;
	
endmodule

module FUllAdder (
	input logic A, B, Cin,
	output logic Cout, S
);

	assign S = A ^ B ^ Cin;
	assign Cout = (A & B) | (B & Cin) | (Cin & A);
endmodule



