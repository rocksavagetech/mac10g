#!/bin/bash

echo "*** Removing old reports and logs"
rm *.log *.rpt


# Synthesize each of the test cases
declare -a arr=(default)
declare -a arr=(default)
for testCase in "${arr[@]}"
do
  echo "*** Synthesizing test case:  " $testCase
  echo "" 
  yosys -Qv 1 -l yosys.log mac10g.yo.tcl  
  echo "" 
  
  echo "Dff gate count report" 
  echo "---------------------------------------------------"
  file=yosys.log
  areaLine=$(grep "Chip area" $file)
  floatArea=$(printf "%s\n" "$areaLine" | cut -d':' -f 2)
  intArea=$(echo ${floatArea%.*})
  gates=$(echo "$intArea/0.798" | bc)
  echo -e "$testCase = 	 $gates gates" >> ./area_summary.rpt
  echo -e "$testCase = 	 $gates gates" 
  echo ""

  echo "*** Running STA on " $testCase
  sta -no_init -no_splash -exit mac10g.sta.tcl | tee ./timing.rpt
  timing=`grep slack ./timing.rpt`
  echo -e "$testCase = 	 $timing" >> ./timing_summary.rpt 
  echo -e "$testCase = 	 $timing"
done
