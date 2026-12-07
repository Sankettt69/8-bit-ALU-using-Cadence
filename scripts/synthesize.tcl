################################################
# Genus Synthesis Script
# Design : 8-bit Normal ALU
# Library : 90nm FOUNDRY
# Run : genus -f synthesize.tcl (from the scripts folder)
################################################

# Step 1: Library and HDL search paths
set LIB_PATH "/home/install/FOUNDRY/digital/90nm/dig/lib"
set_db init_lib_search_path $LIB_PATH
set_db init_hdl_search_path ../rtl

# Step 2: Load timing library
set_db library $LIB_PATH/slow.lib

# Step 3: Read RTL (submodules first, top module last)
read_hdl -language v2001 ../rtl/array_mult_8x8.v
read_hdl -language v2001 ../rtl/restoring_div_8.v
read_hdl -language v2001 ../rtl/alu_normal.v

# Step 4: Elaborate top module
elaborate alu_normal

# Step 5: Check design
check_design -unresolved

# Step 6: Timing constraints
# Auto-detect whether the design has a port named clk
set clk_ports [get_db ports -if {.name == clk}]

if {[llength $clk_ports] > 0} {
    # Sequential design: real clock port exists
    puts "INFO: clk port found, using real clock"
    create_clock -name clk -period 100 [get_ports clk]
    set_input_delay 2.0 -clock clk [remove_from_collection [all_inputs] [get_ports clk]]
    set_output_delay 2.0 -clock clk [all_outputs]
} else {
    # Combinational design: use a virtual clock
    puts "INFO: no clk port, using virtual clock"
    create_clock -name vclk -period 100
    set_input_delay 2.0 -clock vclk [all_inputs]
    set_output_delay 2.0 -clock vclk [all_outputs]
}

# Step 7: Synthesis
syn_generic
syn_map
syn_opt

# Step 8: Reports
file mkdir ../reports
report_timing > ../reports/timing_normal.rpt
report_area > ../reports/area_normal.rpt
report_power > ../reports/power_normal.rpt
report_gates > ../reports/gates_normal.rpt
report_qor > ../reports/qor_normal.rpt

# Step 9: Write outputs for Innovus
file mkdir ../synthesis
write_hdl > ../synthesis/alu_normal_netlist.v
write_sdc > ../synthesis/alu_normal.sdc
write_db ../synthesis/alu_normal.db

# Optional: one-shot Innovus-ready export (netlist + sdc + setup script)
# write_design -innovus -base_name ../synthesis/alu_normal

puts "Synthesis completed"
