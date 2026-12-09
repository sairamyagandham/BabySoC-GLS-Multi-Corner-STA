module vsdbabysoc (
   output wire OUT,
   output wire OUT_DIFF,
   input wire reset,
   input wire VCO_IN,
   input wire ENb_CP,
   input wire ENb_VCO,
   input wire REF,
   input wire VREFH,
   input wire VREFL
);
   wire CLK;
   wire [9:0] RV_TO_DAC;
   wire [9:0] RV_TO_DAC_INV;
   wire OUT1;
   wire OUT2;

   rvmyth core (
      .OUT(RV_TO_DAC),
      .OUT_INV(RV_TO_DAC_INV),
      .CLK(CLK),
      .reset(reset)
   );

   avsdpll pll (
      .CLK(CLK),
      .VCO_IN(VCO_IN),
      .ENb_CP(ENb_CP),
      .ENb_VCO(ENb_VCO),
      .REF(REF)
   );

   avsddac dac1 (
      .OUT(OUT1),
      .D(RV_TO_DAC),
      .VREFH(VREFH),
      .VREFL(VREFL)
   );

   avsddac dac2 (
      .OUT(OUT2),
      .D(RV_TO_DAC_INV),
      .VREFH(VREFH),
      .VREFL(VREFL)
   );

   assign OUT = OUT1;
endmodule
