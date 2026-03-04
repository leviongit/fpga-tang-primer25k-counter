module top (
  input logic clk,
  input logic s1,
  output logic [7:0] leds,
  output logic sel,
  output logic [6:0] segs
);

  logic [32:0] clkc = 33'h0;

  always@(posedge clk or posedge s1) begin
    if (s1) clkc <= 0;
    else clkc <= clkc + 1;
  end

  assign leds = ~clkc[$bits(clkc)-1 -: 8];

  hex2_driver #(
    .SWC_FREQ(200)
  ) h2d (
    .clk(clk),
    .val(clkc[$bits(clkc)-1 -: 8]),
    .sel(sel),
    .segs(segs)
  );
endmodule
