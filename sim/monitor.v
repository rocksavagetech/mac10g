module monitor (
  input clk, 
  input reset,
  input tx_dcm_locked,
  input rx_dcm_locked,
  // Tx AXIS
  input rx_axis_aresetn,
  input [63:0] rx_axis_tdata,
  input [7:0] rx_axis_tkeep,
  input rx_axis_tvalid,
  input rx_axis_tlast,
  input rx_axis_tuser,
  // Sim info, stim_axis_tx
  input input_pkts_done,
  input [63:0] aborted_pkts,
  input [63:0] pushed_pkts,
  // Sim info, xgmii_connect
  output [63:0] pkts_detected,
  output [63:0] corrupted_pkts
  );  

  assign xgmii_rxd = 0;
  assign xgmii_rxc = 0;
  assign pkts_detected = 0;
  assign corrupted_pkts = 0;

endmodule