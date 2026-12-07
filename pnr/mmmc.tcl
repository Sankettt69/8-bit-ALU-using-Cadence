create_library_set -name slow_lib -timing [list /home/install/FOUNDRY/digital/90nm/dig/lib/slow.lib]
create_constraint_mode -name func -sdc_files [list ../synthesis/alu_normal.sdc]
create_rc_corner -name rc_typ -T 25
create_delay_corner -name slow_corner -library_set slow_lib -rc_corner rc_typ
create_analysis_view -name slow_view -delay_corner slow_corner -constraint_mode func
set_analysis_view -setup {slow_view} -hold {slow_view}
