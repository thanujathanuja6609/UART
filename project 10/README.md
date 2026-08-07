# Traffic Light Controller using Verilog

## Overview

This project implements a Traffic Light Controller using Verilog HDL. The controller cycles through Green, Yellow, and Red lights for two intersecting roads.

## Features

- Finite State Machine (FSM) based design
- Automatic traffic light sequencing
- Verilog HDL implementation
- Testbench included
- Simulation waveform

## State Sequence

Road A        | Road B
------------- | -------------
Green         | Red
Yellow        | Red
Red           | Green
Red           | Yellow

## Files

src/
- traffic_light_controller.v

tb/
- traffic_light_controller_tb.v

simulation/
- waveform.png

## Software

- ModelSim
- Vivado
- Icarus Verilog
- GTKWave

## Simulation

Compile

iverilog -o traffic traffic_light_controller.v traffic_light_controller_tb.v

Run

vvp traffic

Open Waveform

gtkwave traffic.vcd

## Author

Your Name