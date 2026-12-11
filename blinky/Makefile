.RECIPEPREFIX = >
RTL   = rtl/blinky.v
TB    = sim/blinky_tb.v
BUILD = build

.PHONY: sim lint wave clean

sim: $(RTL) $(TB)
> mkdir -p $(BUILD)
> iverilog -g2012 -Wall -o $(BUILD)/blinky_tb $(TB) $(RTL)
> vvp $(BUILD)/blinky_tb

lint:
> verilator --lint-only -Wall $(RTL)

wave: sim
> gtkwave $(BUILD)/blinky.vcd &

clean:
> rm -rf $(BUILD)
