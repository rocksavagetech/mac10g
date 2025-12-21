create_clock -period 5.0 -waveform {0 2.5} tx_clk0
create_clock -period 5.0 -waveform {0 2.5} rx_clk0
set_input_delay -clock tx_clk0 1.0 {reset}
set_input_delay -clock tx_clk0 1.0 {tx_dcm_locked}
set_input_delay -clock rx_clk0 1.0 {rx_dcm_locked}

# Flow control
set_input_delay -clock tx_clk0 1.0 {tx_ifg_delay[*]}
set_input_delay -clock tx_clk0 1.0 {pause_val[*]}
set_input_delay -clock tx_clk0 1.0 {pause_req}

# Conf and status vectors
set_input_delay -clock tx_clk0 1.0 {tx_configuration_vector[*]}
set_input_delay -clock rx_clk0 1.0 {rx_configuration_vector[*]}
set_output_delay -clock tx_clk0 1.0 {status_vector[*]}

# Xilinx-incompatible control signals
set_input_delay -clock tx_clk0 1.0 {cfg_station_macaddr[*]}
set_input_delay -clock tx_clk0 1.0 {cfg_rx_pause_enable}
set_input_delay -clock tx_clk0 1.0 {cfg_sub_quanta_count[*]}
set_input_delay -clock tx_clk0 1.0 {carrier_sense}

# Statistic Vector Signals
set_output_delay -clock tx_clk0 1.0 {tx_statistics_vector[*]}
set_output_delay -clock tx_clk0 1.0 {tx_statistics_valid}
set_output_delay -clock tx_clk0 1.0 {rx_statistics_vector[*]}
set_output_delay -clock tx_clk0 1.0 {rx_statistics_valid}
    
# XGMII
set_output_delay -clock tx_clk0 1.0 {xgmii_txd[*]}
set_output_delay -clock tx_clk0 1.0 {xgmii_txc[*]}
set_input_delay -clock rx_clk0 1.0 {xgmii_rxd[*]}
set_input_delay -clock rx_clk0 1.0 {xgmii_rxc[*]}

# Tx AXIS
set_input_delay -clock tx_clk0 1.0 {tx_axis_aresetn}
set_input_delay -clock tx_clk0 1.0 {tx_axis_tdata[*]}
set_input_delay -clock tx_clk0 1.0 {tx_axis_tkeep[*]}
set_input_delay -clock tx_clk0 1.0 {tx_axis_tvalid}
set_output_delay -clock tx_clk0 1.0 {tx_axis_tready}
set_input_delay -clock tx_clk0 1.0 {tx_axis_tlast}
set_input_delay -clock tx_clk0 1.0 {tx_axis_tuser}

# Rx AXIS
set_input_delay -clock rx_clk0 1.0 {rx_axis_aresetn}
set_output_delay -clock rx_clk0 1.0 {rx_axis_tdata[*]}
set_output_delay -clock rx_clk0 1.0 {rx_axis_tkeep[*]}
set_output_delay -clock rx_clk0 1.0 {rx_axis_tvalid}
set_output_delay -clock rx_clk0 1.0 {rx_axis_tlast}
set_output_delay -clock rx_clk0 1.0 {rx_axis_tuser}
set_output_delay -clock rx_clk0 1.0 {rx_good_frames[*]}
set_output_delay -clock rx_clk0 1.0 {rx_bad_frames[*]}