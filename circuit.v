// tiny_rv32i_step0.v : ADDI + EBREAK only (toy bring-up)
module tiny_rv32i_step0(input clk, input rst_n, output reg halted);
  reg [31:0] pc; 
  reg [31:0] regs[0:31];
  reg [31:0] imem[0:15]; 
  integer i;

  wire [31:0] inst = imem[pc[5:2]];           // 16 words ROM
  wire [6:0]  op   = inst[6:0];
  wire [2:0]  f3   = inst[14:12];
  wire [4:0]  rd   = inst[11:7];
  wire [4:0]  rs1  = inst[19:15];
  wire [31:0] immI = {{20{inst[31]}}, inst[31:20]}; // I-type sign-imm

  wire is_addi   = (op==7'h13) && (f3==3'b000);     // ADDI
  wire is_ebreak = (inst==32'h0010_0073);           // EBREAK

  initial begin
    imem[0]=32'h0050_0093; // addi x1,x0,5
    imem[1]=32'h0010_0093; // addi x1,x0,1 (上書き例)
    imem[2]=32'h0010_0073; // ebreak (halt)
    for(i=3;i<16;i=i+1) imem[i]=32'h0000_0013; // addi x0,x0,0 (NOP)
  end

  always @(posedge clk) begin
    if(!rst_n) begin pc<=0; halted<=0; for(i=0;i<32;i=i+1) regs[i]<=0; end
    else if(!halted) begin
      if(is_ebreak) halted <= 1;
      else begin
        pc <= pc + 4;
        if(is_addi && (rd!=0)) regs[rd] <= regs[rs1] + immI;
        regs[0] <= 0; // x0 hardwired
      end
    end
  end
endmodule