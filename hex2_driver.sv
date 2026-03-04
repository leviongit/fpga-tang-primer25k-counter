module hex2_driver #(
  CLK_FREQ = 50_000_000,
  SWC_FREQ = 100
) (
  input logic clk,
  input bit [7:0] val,
  output logic sel,
  output logic [6:0] segs
);
  /*
   *  AAA
   * F   B
   * F   B
   *  GGG
   * E   C
   * E   C
   *  DDD
   * 
   *     7'bGFEDCBA
   * 0 = 7'b0111111
   * 1 = 7'b0000110
   * 2 = 7'b1011011
   * 3 = 7'b1001111
   * 4 = 7'b1100110
   * 5 = 7'b1101101
   * 6 = 7'b1111101
   * 7 = 7'b0000111
   * 8 = 7'b1111111
   * 9 = 7'b1101111
   * A = 7'b1110111
   * B = 7'b1111100
   * C = 7'b0111001
   * D = 7'b1011110
   * E = 7'b1111001
   * F = 7'b1110001
   */

  localparam [0:15][6:0] SEGVS = ~{
    7'b0111111, 7'b0000110, 7'b1011011, 7'b1001111,
    7'b1100110, 7'b1101101, 7'b1111101, 7'b0000111,
    7'b1111111, 7'b1101111, 7'b1110111, 7'b1111100,
    7'b0111001, 7'b1011110, 7'b1111001, 7'b1110001
  };

  localparam CLK_CYCLS = CLK_FREQ/SWC_FREQ;
  localparam CTR_WIDTH = $clog2(CLK_CYCLS);

  logic [CTR_WIDTH-1:0] ctr;
  logic sel_r = 0;
  assign sel = ~sel_r;

  always_ff@(posedge clk) begin
    if (ctr >= CLK_CYCLS) begin 
      sel_r <= ~sel_r;
      ctr <= 0;
    end else begin
      ctr <= (CTR_WIDTH)'(ctr + 1);
      segs <= SEGVS[val[(sel_r)*4 +: 4]];
    end;
  end;
endmodule