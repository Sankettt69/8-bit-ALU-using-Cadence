# ####################################################################

#  Created by Genus(TM) Synthesis Solution 21.14-s082_1 on Tue Oct 06 14:18:27 IST 2026

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design alu_normal

create_clock -name "vclk" -period 100.0 -waveform {0.0 50.0} 
set_clock_gating_check -setup 0.0 
set_input_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {a[7]}]
set_input_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {a[6]}]
set_input_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {a[5]}]
set_input_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {a[4]}]
set_input_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {a[3]}]
set_input_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {a[2]}]
set_input_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {a[1]}]
set_input_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {a[0]}]
set_input_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {b[7]}]
set_input_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {b[6]}]
set_input_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {b[5]}]
set_input_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {b[4]}]
set_input_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {b[3]}]
set_input_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {b[2]}]
set_input_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {b[1]}]
set_input_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {b[0]}]
set_input_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {opcode[3]}]
set_input_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {opcode[2]}]
set_input_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {opcode[1]}]
set_input_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {opcode[0]}]
set_output_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {result[15]}]
set_output_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {result[14]}]
set_output_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {result[13]}]
set_output_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {result[12]}]
set_output_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {result[11]}]
set_output_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {result[10]}]
set_output_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {result[9]}]
set_output_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {result[8]}]
set_output_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {result[7]}]
set_output_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {result[6]}]
set_output_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {result[5]}]
set_output_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {result[4]}]
set_output_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {result[3]}]
set_output_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {result[2]}]
set_output_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {result[1]}]
set_output_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports {result[0]}]
set_output_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports zero_flag]
set_output_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports carry_flag]
set_output_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports overflow_flag]
set_output_delay -clock [get_clocks vclk] -add_delay 2.0 [get_ports valid_flag]
set_wire_load_mode "enclosed"
