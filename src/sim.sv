module sim;
  int x;
  logic [7:0] display_reg;

  initial begin
    if ($fscanf(32'h8000_0000, "%x", x) == 1) begin
      display_reg = x[7:0];
      $display("%02x", display_reg);
    end
    $finish;
  end
endmodule