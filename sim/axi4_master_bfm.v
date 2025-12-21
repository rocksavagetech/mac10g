/*  WS - 12-20-2025
    This is currently a stub that should be populated with a real 
    bus functional model.

    Note that the signals are *NOT* compliant to the AMBA AXI standard. It's
    not clear why the original author wrote the code in such a sloppy way. 
    It is preserved here so that it will compile. 

    Future versions of this code should try to get this closer to the 
    standard. Similarly the MAC code should be upgraded.
*/

module axi4_master_bfm (
  input clk,
  input reset,
  input tx_dcm_locked, // not AXI
  input rx_dcm_locked, // not AXI

  // AXI interface (non-compliant names!)
  input tx_axis_aresetn,
  output [63:0] tx_axis_tdata,
  output [7:0] tx_axis_tkeep,
  output tx_axis_tvalid,
  output tx_axis_tready,
  output tx_axis_tlast,
  output tx_axis_tuser,

  // Sim info
  output input_pkts_done,
  output [63:0] aborted_pkts,
  output [63:0] pushed_pkts
  );

  // stub code that simply drives all outputs to zero
  assign tx_axis_tkeep = 0;
  assign tx_axis_tvalid = 0;
  assign tx_axis_tready = 0;
  assign tx_axis_tlast = 0;
  assign tx_axis_tuser = 0;
  assign pkts_done = 0;
  assign aborted_pkts = 0;
  assign pushed_pkts = 0;

endmodule
