## 100 MHz Clock
set_property PACKAGE_PIN W5 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.00 [get_ports clk]

## Shift Button (BTN0)
set_property PACKAGE_PIN U18 [get_ports shift_btn]
set_property IOSTANDARD LVCMOS33 [get_ports shift_btn]

## Reset (BTN1)
set_property PACKAGE_PIN W19 [get_ports reset]
set_property IOSTANDARD LVCMOS33 [get_ports reset]

## Data Input Switch
set_property PACKAGE_PIN V17 [get_ports data_in]
set_property IOSTANDARD LVCMOS33 [get_ports data_in]

## LEDs
set_property PACKAGE_PIN U16 [get_ports {Q[0]}]
set_property PACKAGE_PIN E19 [get_ports {Q[1]}]
set_property PACKAGE_PIN U19 [get_ports {Q[2]}]
set_property PACKAGE_PIN V19 [get_ports {Q[3]}]
set_property PACKAGE_PIN W18 [get_ports {Q[4]}]
set_property PACKAGE_PIN U15 [get_ports {Q[5]}]
set_property PACKAGE_PIN U14 [get_ports {Q[6]}]
set_property PACKAGE_PIN V14 [get_ports {Q[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports Q]
