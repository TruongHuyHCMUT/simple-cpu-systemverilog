`timescale 1ns/1ps

module tb_CPU;

  // ==== Khai báo tín hiệu ====
  logic clk, rst_n, Run_n;
  logic [8:0] Din;
  logic Done, Cout;
  logic [7:0] Rin;
  logic [8:0] opcode, Bus;
  logic [8:0] wire_0, wire_1, wire_2, wire_3, wire_4, wire_5, wire_6, wire_7;
  logic [8:0] wire_8, wire_9, ADDSUB_RESULT;

  // ==== Gọi DUT ====
  CPU uut (
    .clk_n(clk),
    .rst_n(rst_n),
    .Run_n(Run_n),
    .Din(Din),
    .Done(Done),
    .Cout(Cout),
    .Rin(Rin),
    .opcode(opcode),
    .Bus(Bus),
    .wire_0(wire_0),
    .wire_1(wire_1),
    .wire_2(wire_2),
    .wire_3(wire_3),
    .wire_4(wire_4),
    .wire_5(wire_5),
    .wire_6(wire_6),
    .wire_7(wire_7),
    .wire_8(wire_8),
    .wire_9(wire_9),
    .ADDSUB_RESULT(ADDSUB_RESULT)
  );

  // ==== Clock 10ns ====
  initial clk = 0;
  always #5 clk = ~clk;

  // ==== Kịch bản mô phỏng ====
  initial begin
    // Ghi waveform
    $dumpfile("cpu_tb.vcd");
    $dumpvars(0, tb_CPU);

    // Reset
    rst_n = 0;
    Run_n = 0;
    Din   = 9'b0;
    #15 rst_n = 1;

    // Test 1: nạp immediate (MVI) vào R1
    // opcode = 001 (MVI), dest = R1, immediate = 5
    Din   = 9'b001_001_101; // ví dụ
    Run_n = 1;
    #20 Run_n = 0;

    // Chờ CPU xử lý
    #50;

    // Test 2: MV (chuyển giá trị từ R1 sang R2)
    Din   = 9'b000_010_001; 
    Run_n = 1;
    #20 Run_n = 0;

    #50;

    // Test 3: ADD R2 + R1 -> A (ví dụ opcode = 010)
    Din   = 9'b010_010_001;
    Run_n = 1;
    #20 Run_n = 0;

    #100;

    $finish;
  end

endmodule
