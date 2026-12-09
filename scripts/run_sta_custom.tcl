set lib_dir "./libs"
set corners [list \
    "tt_025C_1v80" \
    "ss_100C_1v60" \
    "ss_100C_1v40" \
    "ss_n40C_1v76" \
    "ss_n40C_1v60" \
    "ss_n40C_1v44" \
    "ss_n40C_1v40" \
    "ss_n40C_1v35" \
    "ss_n40C_1v28" \
    "ff_n40C_1v56" \
    "ff_n40C_1v65" \
    "ff_n40C_1v76" \
    "ff_100C_1v65" \
]

set fp [open "custom_results.csv" "w"]
puts $fp "Corner,Worst_Setup_Slack,Worst_Hold_Slack,WNS,TNS"

foreach corner $corners {
    read_liberty -min $lib_dir/sky130_fd_sc_hd__${corner}.lib
    read_liberty -max $lib_dir/sky130_fd_sc_hd__${corner}.lib
    read_liberty -min avsdpll_sta.lib
    read_liberty -max avsdpll_sta.lib
    read_liberty -min ../src/lib/avsddac.lib
    read_liberty -max ../src/lib/avsddac.lib

    read_verilog vsdbabysoc.synth.v
    link_design vsdbabysoc
    read_sdc vsdbabysoc_custom.sdc

    set setup_slack [sta::worst_slack -max]
    set hold_slack  [sta::worst_slack -min]
    set wns         [sta::worst_negative_slack -max]
    set tns         [sta::total_negative_slack -max]

    puts $fp "$corner,$setup_slack,$hold_slack,$wns,$tns"

    if {$corner == "ss_n40C_1v35"} {
        report_checks -path_delay max -fields {slew cap input_pins net} -digits 4 > ss_n40C_1v35_setup.rpt
        report_checks -path_delay min -fields {slew cap input_pins net} -digits 4 > ss_n40C_1v35_hold.rpt
    }
}
close $fp
exit
