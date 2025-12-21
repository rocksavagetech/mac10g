# core files
../src/nfmac10g.v
../src/rst_mod.v
../src/tx.v
# submodules to tx.v
../src/padding_ctrl.v
../src/axis2xgmii.v
../src/rx.v
# submodules to xx.v
../src/rxpause.v
../src/xgmii2axis.v

# test bench files
./nfmac10g_loopback_tb.v
./axi4_master_bfm.v
./xgmii_bfm.v
./monitor.v
