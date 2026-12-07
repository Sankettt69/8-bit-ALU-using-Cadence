set LIB /home/install/FOUNDRY/digital/90nm/dig

set init_verilog ../synthesis/alu_normal_netlist.v
set init_top_cell alu_normal
set init_lef_file [list $LIB/lef/gsclib090_tech.lef $LIB/lef/gsclib090_macro.lef]
set init_mmmc_file ./mmmc.tcl
set init_pwr_net VDD
set init_gnd_net VSS

init_design

# Print routing layer names and directions to confirm Metal5=H, Metal6=V
puts [get_db layers -if {.type == routing} .name]
puts [get_db layers -if {.type == routing} .direction]

floorPlan -site gsclib090site -r 1.0 0.7 10 10 10 10

globalNetConnect VDD -type pgpin -pin VDD -inst * -verbose
globalNetConnect VSS -type pgpin -pin VSS -inst * -verbose

addRing -nets {VDD VSS} -type core_rings \
        -layer {top Metal5 bottom Metal5 left Metal6 right Metal6} \
        -width 2 -spacing 1 -offset 1

sroute -nets {VDD VSS}

place_design
optDesign -preCTS
routeDesign
optDesign -postRoute

verify_drc
verifyConnectivity
saveDesign alu_normal_final.enc
streamOut alu_normal.gds
