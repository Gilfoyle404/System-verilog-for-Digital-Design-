module mux2to1 (
  input   logic a,
  input   logic b,
  input   logic sel,
  output  logic y
);

  // Write your logic here
  
  assign y = sel?b:a;

endmodule
