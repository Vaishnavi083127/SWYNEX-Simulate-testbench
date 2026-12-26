**# SWYNEX Internship – Task 3: Simulate Testbench**



\## 1. Project Overview

This project implements and simulates a digital controller using Verilog HDL as part of the SWYNEX VLSI Design Internship.



The objective is to verify the controller's functionality using the supplied practice data and a Verilog testbench.



\## 2. Tools Used

\- Xilinx Vivado 2025.1

\- Verilog HDL

\- Vivado Behavioral Simulation

\- Windows



\## 3. Design Functionality

The digital controller has the following inputs:

\- clk

\- reset

\- enable

\- input\_a

\- input\_b



Output:

\- y



The controller produces output HIGH when reset is LOW, enable is HIGH, and both inputs are HIGH.



Boolean expression:



Y = NOT(reset) AND enable AND input\_a AND input\_b



The design uses an asynchronous active-high reset.



\## 4. Simulation

A Verilog testbench was created to verify all 16 supplied practice-data combinations.



Simulation results:

\- Total test cases: 16

\- Passed: 16

\- Failed: 0

\- Errors: 0



Simulation status: ALL\_TESTS\_PASSED



\## 5. Validation

\- Normal input validation: PASS (16/16 test cases).

\- Missing or empty input validation: NOT TESTED.

\- Constraint violation validation: NOT TESTED.



The current RTL does not include explicit missing-input or invalid-input detection.



\## 6. Assumptions and Limitations

\- Reset is asynchronous and active HIGH.

\- The controller uses a rising-edge clock.

\- Inputs and output are one-bit digital signals.

\- Verification was performed using behavioral simulation.

\- FPGA hardware testing was not performed.

\- Missing and invalid input detection is not implemented.



## 7. Project Files

All files are currently stored in the root directory of this repository.

- `digital_controller.v` – RTL design
- `tb_digital_controller.v` – Verilog testbench
- `Task3_Simulation_Pass.png` – Simulation console evidence
- `Task3_Waveform.png` – Simulation waveform evidence
- `Task3_Validation_Results.csv` – Validation results
- `practice-data (2).csv` – Supplied practice data
- `data-dictionary (2).csv` – Supplied data dictionary
- `validation-template (1).csv` – Supplied validation template


\## 8. Conclusion

The digital controller was successfully simulated in Vivado 2025.1. All 16 supplied practice-data test cases passed with zero errors.



