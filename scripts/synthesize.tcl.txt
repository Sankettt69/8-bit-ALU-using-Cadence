#===================================================
# Genus Synthesis Script
# Design  : 8-bit Normal ALU
# Library : 90nm FOUNDRY
# Path    : /home/install/FOUNDRY/digital/90nm
#===================================================

# ---- Step 1: Library path ----
set LIB_PATH "/home/install/FOUNDRY/digital/90nm/dig/lib"
set_db init_lib_search_path "$LIB_PATH"
set_db init_hdl_search_path "../rtl"

# ---- Step 2: Load timing library ----
read_libs "$LIB_PATH/slow.lib"

# ---- Step 3: Read RTL files ----
read_hdl -language v2001 ../rtl/array_mult_8x8.v
read_hdl -language v2001 ../rtl/restoring_div_8.v
read_hdl -language v2001 ../rtl/alu_normal.v

# ---- Step 4: Elaborate ----
elaborate alu_normal

# ---- Step 5: Check design ----
check_design -unresolved

# ---- Step 6: Set current design ----
current_design alu_normal

# ---- Step 7: Timing constraints ----
create_clock -name clk -period 100 [get_ports clk]
set_input_delay  2.0 -clock clk [all_inputs]
set_output_delay 2.0 -clock clk [all_outputs]

# ---- Step 8: Synthesis ----
syn_generic
syn_map
syn_opt

# ---- Step 9: Reports ----
report_timing > ../reports/timing_normal.rpt
report_area   > ../reports/area_normal.rpt
report_power  > ../reports/power_normal.rpt
report_gates  > ../reports/gates_normal.rpt
report_qor    > ../reports/qor_normal.rpt

# ---- Step 10: Write outputs for Innovus ----
write_hdl  > ../synthesis/alu_normal_netlist.v
write_sdc  > ../synthesis/alu_normal.sdc
write_db     ../synthesis/alu_normal.db

puts "==============================="
puts "Normal ALU Synthesis Complete!"
puts "Check reports/ folder"
puts "==============================="