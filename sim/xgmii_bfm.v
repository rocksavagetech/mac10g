/*  WS - 12-20-2025
    This is currently a stub that should be populated with a real 
    bus functional model.

    Note that the signals are *NOT* compliant to the AMBA AXI standard. It's
    not clear why the original author wrote the code in such a sloppy way. 
    It is preserved here so that it will compile. 

    Future versions of this code should try to get this closer to the 
    standard. Similarly the MAC code should be upgraded.
*/

module xgmii_bfm (
  input clk, 
  input reset,
  input tx_dcm_locked,
  input rx_dcm_locked,
  // XGMII
  input [63:0] xgmii_txd,
  input [7:0] xgmii_txc,
  output [63:0] xgmii_rxd,
  output [7:0] xgmii_rxc,
  // Sim info
  output [63:0] pkts_detected,
  output [63:0] corrupted_pkts
  );  

  assign xgmii_rxd = 0;
  assign xgmii_rxc = 0;
  assign pkts_detected = 0;
  assign corrupted_pkts = 0;

endmodule
