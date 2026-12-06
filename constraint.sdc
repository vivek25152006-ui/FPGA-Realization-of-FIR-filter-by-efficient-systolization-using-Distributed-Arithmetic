# ####################################################################
# Created by Genus(TM) Synthesis Solution 21.14-s082_1
# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design top8

set_clock_gating_check -setup 0.0 
set_wire_load_mode "enclosed"

# ====================================================================
# Clock Definition
# ====================================================================
# Defines a 100 MHz clock (10 ns period) with a 50% duty cycle on port 'clk'
create_clock -name "clk" -period 10.0 -waveform {0.0 5.0} [get_ports clk]

# Model clock network uncertainties (jitter, skew, setup/hold margin)
set_clock_uncertainty -setup 0.2 [get_clocks clk]
set_clock_uncertainty -hold 0.1 [get_clocks clk]

# Model clock transition times (slew rate)
set_clock_transition 0.1 [get_clocks clk]
