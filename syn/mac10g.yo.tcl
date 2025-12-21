yosys -import

# Read in all the Verilog files in the filelist
set f [open filelist.f]
while {[gets $f line] > -1} {
  read_verilog -sv $line
}
close $f

# Synthesize, optimize, write out netlist and report
hierarchy -check -top nfmac10g
synth -top nfmac10g
flatten
dfflibmap -liberty stdcells.lib
abc -liberty stdcells.lib
opt_clean -purge
write_verilog -noattr mac10g_net.v
stat -liberty stdcells.lib