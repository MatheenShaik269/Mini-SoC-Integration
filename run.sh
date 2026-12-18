
#!/bin/bash

echo "================================"
echo "      MINI SOC SIMULATION"
echo "================================"

echo "Compiling Verilog files..."

verilator --binary -j 0 -Wall \
    counter.v alu.v mux2x1.v mini_soc.v mini_soc_tb.v \
    --top-module mini_soc_tb \
    --timing \
    --trace \
    -Wno-fatal

if [ $? -ne 0 ]; then
    echo "Compilation failed!"
    exit 1
fi

echo "Compilation successful!"

if [ ! -f obj_dir/Vmini_soc_tb ]; then
    echo "Simulation executable not found!"
    exit 1
fi

echo "Running simulation..."

./obj_dir/Vmini_soc_tb

if [ $? -ne 0 ]; then
    echo "Simulation failed!"
    exit 1
fi

echo "Opening GTKWave..."

gtkwave dump.vcd

echo "Simulation completed!"

