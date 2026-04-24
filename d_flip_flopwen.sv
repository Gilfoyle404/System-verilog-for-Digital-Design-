module dff_with_en (
  input   logic   clk,
  input   logic   reset,

  input   logic   d_i,
  input   logic   en_i,

  output  logic   q_o
);

  // Write your logic here
  
  always_ff @(posedge clk or posedge reset) begin
    if (reset)
      q_o <= 1'b0;
    else if (en_i)
      q_o <= d_i;
  end

endmodule
