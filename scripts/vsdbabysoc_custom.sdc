create_clock -name clk -period 10.75 [get_pins pll/CLK]
set_clock_uncertainty -setup 0.20 [get_clocks clk]
set_clock_uncertainty -hold  0.02 [get_clocks clk]
