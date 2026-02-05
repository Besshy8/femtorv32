`timescale 1ns/1ps
module tb;
  reg clk = 0;
  reg rst_n = 0;
  wire halted;

  // DUT (Design Under Test)
  tiny_rv32i_step0 dut(.clk(clk), .rst_n(rst_n), .halted(halted));

  // clock: 100MHz (period 10ns)
  always #5 clk = ~clk;

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb);   // 波形に tb 配下を全部出す
    $display("time  rst_n  pc        inst       x1   halted");

    // reset: 2 cycles
    repeat (2) @(posedge clk);
    rst_n = 1;

    // run until halted or timeout
    repeat (20) begin
      @(posedge clk);
      $display("%4t   %0d   %08h  %08h  %0d    %0d",
               $time, rst_n, dut.pc, dut.inst, dut.regs[1], halted);
      if (halted) $finish;
    end
    $display("TIMEOUT (halted not asserted)");
    $finish;
  end
endmodule