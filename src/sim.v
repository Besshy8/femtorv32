// sim.v (Verilog-2001 style)
module sim;
  integer insn_i;          // $fscanf の受け取り用（32bit相当）
  reg [15:0] insn;         // 16bit命令
  reg [7:0]  display_reg;  // 表示用レジスタ（8bit）
  reg [7:0] stack [0:255];    // スタック（256個の8bit）
  reg [7:0] sp;             // スタックポインタ（8bit）

  initial begin : RUN
    sp = 8'h00;
    display_reg = 8'h00;

    // stdin(標準入力) から 16進数を1個ずつ読む（例: 0104 / 0305 / 0200）
    while ($fscanf(32'h8000_0000, "%x", insn_i) == 1) begin
      insn = insn_i[15:0];

      // 終了コード
      if (insn == 16'hffff)
        disable RUN;

      // opcode 
      case (insn[15:8])
        8'h01: begin
          // PUSH xx : スタックに xx を積む
          stack[sp] = insn[7:0];
          sp = sp + 1;
        end

        8'h02: begin
          // OUT : スタックの top を表示
          display_reg = stack[sp - 1]; // spは次に積む位置を指しているので、topはsp-1
          $display("%02x", display_reg);
        end

        8'h03: begin
          // ADD  : stack[sp - 2] += stack[sp - 1] 
          stack[sp - 2] = stack[sp - 1] + stack[sp - 2];
          sp = sp - 1;
        end

        8'h04: begin
          // SUB : stack[sp - 2] -= stack[sp - 1] 
          stack[sp - 2] = stack[sp - 2] - stack[sp - 1];
          sp = sp - 1;
        end

        8'h05: begin
          // MUL  : stack[sp - 2] *= stack[sp - 1] 
          stack[sp - 2] = stack[sp - 1] * stack[sp - 2];
          sp = sp - 1;
        end

        8'h06: begin 
          // POP : スタックから top を取り出して捨てる
          sp = sp - 1;
        end
        
        default: begin

        end
      endcase
    end

    $finish;
  end
endmodule