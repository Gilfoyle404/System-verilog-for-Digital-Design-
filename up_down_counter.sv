module counter_up_down (
  input   logic       clk,
  input   logic       reset,

  input   logic       up_i,

  output  logic[3:0]  count_o
);

  // Write your logic here
  
  logic[3:0] count_q;
  logic[3:0] nxt_count;
  
  always_ff @(posedge clk or posedge reset) begin
    if(reset)
      count_q <= 4'h0;
    else
      count_q <= nxt_count;
  end
  
  assign nxt_count = up_i? count_q + 4'b0001:count_q-4'b0001;
  
  assign count_o = count_q;

endmodule
