read_liberty stdcells.lib
read_verilog mac10g_net.v
link_design nfmac10g
source mac10g.sdc
check_setup
report_checks