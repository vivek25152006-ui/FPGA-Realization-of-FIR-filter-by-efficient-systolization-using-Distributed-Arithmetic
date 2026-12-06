set_attribute lib_search_path /home/vlsi7/FIR_FILter/foundary
set_attribute hdl_search_path /home/vlsi7/FIR_FILter/filters

set_attribute library fast_vdd1v0_basicCells.lib

# Read all design files
read_hdl {room0.v room1.v address8.v systolic8.v top8.v}

# Explicitly elaborate the top-level module
elaborate top8

# Move context to top module (ensures reports know which design to analyze)
cd /designs/top8

# Standard synthesis flow
syn_generic -effort medium
syn_map
syn_opt

# Reports
report_timing
report_area
report_power

# Output generation
write_hdl > netlist.v 
write_sdc > constraint.sdc 

# GUI commands (optional, usually invoked interactively)
gui_report_timing
gui_show
