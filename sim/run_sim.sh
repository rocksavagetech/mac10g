#!/bin/bash

rm -f mac10g
iverilog -o mac10g -c sim_filelist.f
vvp mac10g -fst
gtkwave mac10g_tb.vcd mac10g.gtkw &