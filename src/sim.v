// sim.v (Verilog-2001 style)
module sim;
  integer insn_i;          // $fscanf の受け取り用（32bit相当）
  reg [15:0] insn;         // 16bit命令
  reg [7:0]  reg0;         // CPUのレジスタ（8bit）
  reg [7:0]  display_reg;  // 表示用レジスタ（8bit）

  initial begin : RUN
    reg0 = 8'h00;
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
          // MOV xx : reg0 = xx
          reg0 = insn[7:0];
        end

        8'h03: begin
          // ADD xx : reg0 += xx
          reg0 = reg0 + insn[7:0];
        end

        8'h02: begin
          // OUT : reg0 を表示
          display_reg = reg0;
          $display("%02x", display_reg);
        end

        8'h04: begin
          // SUB xx : reg0 -= xx
          reg0 = reg0 - insn[7:0];
        end

        8'h05: begin
          // MUL xx : reg *= xx
          reg0 = reg0 * insn[7:0];
        end
        
        default: begin

        end
      endcase
    end

    $finish;
  end
endmodule