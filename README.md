SWYNEX VLSI Design Internship – Task 04

Digital Controller Simulation and Timing Analysis

Project Overview

This project is part of the SWYNEX VLSI Design Internship Task 04. The objective is to design and simulate a digital controller using Verilog HDL and document its waveform behaviour, timing assumptions, and validation results using Xilinx Vivado.

Tools Used

HDL: Verilog

Simulation Tool: Xilinx Vivado

Code Editor: Vivado Editor

Simulation Type: Behavioral Simulation

Controller Logic

The digital controller uses four inputs:

reset

enable

input_a

input_b

The output is generated using the following Boolean expression:

assign output_y = (~reset) & enable & input_a & input_b;

Test Cases

A total of 16 functional test cases were simulated by applying different combinations of input values.

Three additional validation scenarios were included:

Normal Case: Valid inputs with the expected output HIGH.

Missing/Unknown Input Case: An unknown (X) input is applied to observe simulation behaviour.

Constraint-Violating Case: A high-impedance (Z) input is applied to check simulation behaviour.

Timing and Waveform Analysis

Simulation timescale: 1ns / 1ps

Each test case is applied for 10 ns.

The waveform is observed in the Vivado simulation window.

The 16 functional test cases cover a total simulation duration of 160 ns.

No physical timing signoff or hardware testing is claimed.

Validation

The expected and observed outputs are compared during simulation. The test results and waveform screenshots are used as validation evidence.

Project Files

digital_controller.v – Verilog design module.

digital_controller_tb.v – Testbench containing functional and validation tests.

simulation_report.pdf – Simulation results and timing analysis.

waveform.png – Vivado waveform screenshot.

practice-data.csv – Original practice input data.

validation-template.csv – Validation records.

Assumptions and Limitations

The project uses synthetic practice data.

The controller is a combinational logic design.

Unknown (X) and high-impedance (Z) values are simulation conditions, not physical missing-input detection.

Results are based on behavioral simulation only.

No FPGA hardware implementation or physical timing signoff is performed.

Conclusion

The digital controller was designed and simulated successfully using Verilog HDL in Xilinx Vivado. Functional test cases and additional validation scenarios were used to observe the output behaviour. Waveform evidence and timing assumptions are documented as part of Task 04.
