# 8-Bit Arithmetic Logic Unit (ALU) using Cadence Tools

<p align="center">
<b>Digital VLSI Design | Verilog HDL | RTL Simulation | Logic Synthesis | Physical Design</b>
</p>

![Verilog](https://img.shields.io/badge/HDL-Verilog-blue)
![Simulation](https://img.shields.io/badge/Simulation-Cadence%20NCLaunch-orange)
![Synthesis](https://img.shields.io/badge/Synthesis-Cadence%20Genus-green)
![PnR](https://img.shields.io/badge/Physical%20Design-Cadence%20Innovus-red)
![Node](https://img.shields.io/badge/Technology-90%20nm-lightgrey)

## 📌 Project Overview

This project covers the design, functional verification, synthesis and physical implementation of an **8-bit Arithmetic Logic Unit (ALU)** using Verilog HDL and Cadence EDA tools.

The ALU accepts two 8-bit operands and a 4-bit opcode and performs arithmetic, logical and shift operations. It produces a 16-bit result and four status flags: Zero, Carry, Overflow and Valid.

The complete ASIC flow is followed: RTL development, functional simulation, logic synthesis and physical design, with area, timing and power analysed after synthesis and after place and route.

| Stage | Tool |
|---|---|
| RTL simulation and functional verification | Cadence NCLaunch |
| RTL synthesis and technology mapping | Cadence Genus 21.14 |
| Floorplanning, placement, routing and physical implementation | Cadence Innovus 21.15 |

The objective is to understand the complete journey from Verilog RTL to a physically implemented ASIC design.

## 🎯 Objectives

- Design an 8-bit ALU using Verilog HDL.
- Implement arithmetic, logical and shift operations.
- Develop separate reusable multiplier and divider modules.
- Verify the RTL with a self-checking testbench.
- Simulate the RTL in Cadence NCLaunch.
- Synthesise the RTL in Cadence Genus.
- Implement the physical design in Cadence Innovus.
- Analyse area, timing and power reports.
- Understand the ASIC RTL-to-GDSII design flow.

## 🛠️ Tools & Technologies

| Component | Technology |
|---|---|
| Hardware Description Language | Verilog HDL (v2001) |
| RTL Simulation | Cadence NCLaunch |
| Logic Synthesis | Cadence Genus 21.14 |
| Physical Design | Cadence Innovus 21.15 |
| Design Type | Combinational ALU (a registered wrapper is also provided) |
| Verification | Self-checking testbench |
| Technology Library | 90 nm standard-cell library, `slow.lib` |
| Operating Condition | Slow corner, 0.9 V, 125 °C |
| Technology Node | 90 nm |
| Timing Constraints | 100 ns virtual clock, 2 ns input delay, 2 ns output delay |

## ⚙️ Design Implementation

### Interface

| Signal | Direction | Width | Description |
|---|---|---|---|
| `a` | Input | 8-bit | First operand |
| `b` | Input | 8-bit | Second operand |
| `opcode` | Input | 4-bit | Operation selector |
| `result` | Output | 16-bit | Operation result |
| `zero_flag` | Output | 1-bit | Set when the result is zero |
| `carry_flag` | Output | 1-bit | Carry, borrow or shifted-out bit |
| `overflow_flag` | Output | 1-bit | Signed arithmetic overflow (ADD, SUB) |
| `valid_flag` | Output | 1-bit | Cleared on division by zero |

### Supported Operations

| Opcode | Operation | Description |
|---|---|---|
| `0000` | ADD | Addition of A and B (9-bit sum gives the carry) |
| `0001` | SUB | Subtraction of A and B (borrow in the carry flag) |
| `0010` | MUL | 8-bit multiplication with 16-bit product |
| `0011` | DIV | Division: quotient in `result[15:8]`, remainder in `result[7:0]` |
| `0100` | AND | Bitwise AND |
| `0101` | OR | Bitwise OR |
| `0110` | XOR | Bitwise XOR |
| `0111` | XNOR | Bitwise XNOR |
| `1000` | NOT | Bitwise NOT of A |
| `1001` | NAND | Bitwise NAND |
| `1010` | NOR | Bitwise NOR |
| `1011` | Unused | Default result (0) |
| `1100` | Unused | Default result (0) |
| `1101` | SHL | Shift A left by 1 (bit shifted out goes to carry) |
| `1110` | SHR | Shift A right by 1 (bit shifted out goes to carry) |
| `1111` | PASS | Pass operand A |

> **Special condition:** on division by zero the ALU outputs `16'hFFFF` and clears `valid_flag`.

### Module Hierarchy

```text
alu_normal_wrapper          (registered wrapper, optional)
        |
        v
    alu_normal              (top module of the Genus and Innovus runs)
        |
        |--- array_mult_8x8
        |
        |--- restoring_div_8
```

| Module | File | Description |
|---|---|---|
| `alu_normal` | `alu_normal.v` | Main ALU: opcode decoder, arithmetic, logic and shift operations, status flags |
| `array_mult_8x8` | `array_mult_8x8.v` | Array multiplier: 8 shifted partial products summed through a chain of seven additions, giving a 16-bit product |
| `restoring_div_8` | `restoring_div_8.v` | Combinational restoring divider: 8 subtract-and-shift steps, giving quotient and remainder |
| `alu_normal_wrapper` | `alu_normal_wrapper.v` | Registers the inputs and outputs (asynchronous reset) for register-to-register timing analysis |

> The Genus and Innovus results below use `alu_normal` as the top module with a virtual clock, because the ALU is purely combinational.

## 🔬 RTL Simulation and Functional Verification

RTL simulation is performed in Cadence NCLaunch to verify functional correctness before synthesis. The self-checking testbench (`tb_alu_normal.v`) applies input combinations, compares each output with the expected value and prints PASS or FAIL for every case.

### Testbench Coverage

| Category | Test Cases |
|---|---|
| ADD | 100 + 50, carry generation (200 + 100), zero addition |
| SUB | 100 - 40, borrow generation (10 - 20) |
| MUL | 12 × 12, maximum multiplication (255 × 255), multiplication by zero |
| DIV | 100 / 5, division with remainder (101 / 5, 7 / 3), divide-by-zero |
| Logic | AND, OR, XOR, XNOR, NOT, NAND, NOR |
| Shift | SHL, SHR, carry during shifting (MSB and LSB shifted out) |
| PASS | Operand A transfer |
| Flags | Zero, Carry, Overflow, Valid |

### Simulation Results

![RTL Simulation](screenshots/rtl_simulation.png)

> Replace the image with your NCLaunch / SimVision waveform screenshot.

### How to Run Simulation

1. Launch Cadence NCLaunch.
2. Create or open the simulation project.
3. Add `array_mult_8x8.v`, `restoring_div_8.v` and `alu_normal.v`.
4. Add `tb_alu_normal.v`.
5. Compile the design and testbench.
6. Set `tb_alu_normal` as the simulation top.
7. Run the simulation.
8. Check the waveforms and the PASS/FAIL messages.

## 🧩 RTL Synthesis Using Cadence Genus

After successful RTL verification, the design is synthesised in Cadence Genus. Synthesis converts the RTL into a gate-level netlist using the 90 nm standard-cell library. The script is `scripts/synthesize_normal.tcl`.

### Synthesis Flow

1. Set the library search path and load `slow.lib` (`read_libs`).
2. Read the Verilog RTL with `read_hdl -language v2001`.
3. Elaborate the top module (`elaborate alu_normal`) and run `check_design -unresolved`.
4. Apply the timing constraints: 100 ns virtual clock, 2 ns input delay and 2 ns output delay.
5. Run `syn_generic`, `syn_map` and `syn_opt`.
6. Generate the timing, area, power, gates and QoR reports.
7. Write the gate-level netlist and the SDC file for Innovus.

### Synthesis Results

**1. Elaborated RTL design**

![Elaborated Design](screenshots/genus_elaborated.png)

**2. Technology-mapped netlist**

![Synthesis Schematic](screenshots/genus_schematic.png)

**3. Area report**

![Area Report](screenshots/genus_area.png)

**4. Timing report**

![Timing Report](screenshots/genus_timing.png)

### Post-Synthesis Summary (Genus)

| Parameter | Result | Report |
|---|---|---|
| Cell count | 579 | `area_normal.rpt` |
| Cell area | 3343.227 µm² | `area_normal.rpt` |
| Worst data-path delay | 14.717 ns | `timing_normal.rpt` |
| Slack (setup) | +81.283 ns, timing met | `timing_normal.rpt` |
| Leakage power | 13.667 µW | `power_normal.rpt` |
| Internal power | 7.567 µW | `power_normal.rpt` |
| Switching power | 4.257 µW | `power_normal.rpt` |
| Total power | 25.491 µW | `power_normal.rpt` |

The worst path starts at input `b[6]` and ends at `result[15]`, so it runs through the arithmetic section (multiplier and divider) and not through the logic or shift units.

## 🏗️ Physical Design Using Cadence Innovus

The gate-level netlist (`alu_normal_netlist.v`) and the constraints (`alu_normal.sdc`) from Genus are the input to physical design in Cadence Innovus, which turns them into a placed and routed layout. The scripts are `scripts/innovus.tcl` and `scripts/viewDefinition.tcl`.

### Physical Design Flow

```text
        Synthesized Netlist + SDC
                |
                v
          Floorplanning
                |
                v
         Power Planning
                |
                v
           Placement
                |
                v
      Placement Optimization
                |
                v
             Routing
                |
                v
      Post-Route Optimization
                |
                v
       Physical Verification
                |
                v
     Reports and Layout Export
```

> Clock Tree Synthesis is part of a standard flow, but it is not needed here: the ALU is combinational and has no clock port, so timing is checked against a virtual clock.

### 1. Floorplanning

Floorplanning defines the core and die dimensions, aspect ratio, utilisation and placement regions. This design uses an aspect ratio of 1.0 and a target core utilisation of 70%.

![Floorplan](screenshots/innovus_floorplan.png)

### 2. Power Planning

Power planning builds the power distribution network (rings and stripes for VDD and VSS) that supplies the standard cells.

![Power Planning](screenshots/innovus_power_plan.png)

### 3. Placement

Placement decides the physical location of every standard cell while optimising timing, congestion and area.

![Placement](screenshots/innovus_placement.png)

### 4. Clock Tree Synthesis (CTS)

Not applicable to this combinational top module (see the note above). Keep this section only if you run the registered wrapper through physical design.

![Clock Tree](screenshots/innovus_cts.png)

### 5. Routing

Routing creates the physical interconnect between the standard cells on the available metal layers.

![Routing](screenshots/innovus_routing.png)

### 6. Final Layout

The final layout is the physically implemented ALU after placement, routing and post-route optimisation.

![Final Layout](screenshots/innovus_final_layout.png)

## 📊 Area Analysis

Area analysis evaluates the standard-cell usage of the synthesised design. The main parameters are total cell area, number of cells, combinational and sequential area, core area and placement utilisation.

| Parameter | Result |
|---|---|
| Number of cells | 579 |
| Cell area | 3343.227 µm² |
| Net area | 0.000 (wire-load model, no net area reported) |
| Target core utilisation | 70% |

![Area Analysis](screenshots/innovus_area.png)

## ⏱️ Timing Analysis

Timing analysis checks whether the design meets the specified constraints. The main parameters are setup slack, hold slack, WNS, TNS and data-path delay.

| Stage | Arrival time | Required time | Slack | Status |
|---|---|---|---|---|
| Genus (post-synthesis) | 16.717 ns | 98.000 ns | +81.283 ns | Met |
| Innovus (post-route) | 19.284 ns | 98.000 ns | +78.716 ns | Met |

The arrival time includes the 2 ns input delay, and the required time is the 100 ns clock period minus the 2 ns output delay. After routing, the worst data-path delay grows from 14.717 ns to 17.284 ns because of wire parasitics. The critical path runs through the ripple-carry adder chain of the array multiplier.

| Derived value | Genus | Innovus |
|---|---|---|
| Minimum period (100 ns minus slack) | 18.717 ns | 21.284 ns |
| Equivalent Fmax | 53.43 MHz | 46.99 MHz |

![Timing Analysis](screenshots/innovus_timing.png)

## ⚡ Power Analysis

Power is divided into three parts:

- **Internal power:** power consumed inside the standard cells.
- **Switching power:** power used to charge and discharge nets.
- **Leakage power:** static power of the transistors.

| Power component | Genus (µW) | Innovus (mW) |
|---|---|---|
| Internal | 7.567 | 0.00768 |
| Switching | 4.257 | 0.00576 |
| Leakage | 13.667 | 0.01370 |
| **Total** | **25.491** | **0.02714** |

Power is a vectorless estimate with default switching activity, so use it to compare designs and not as an absolute figure.

![Power Analysis](screenshots/innovus_power.png)

## 🧪 FPGA Reference (Optional)

The same ALU, wrapped with registered inputs and outputs (`alu_normal_wrapper`) and constrained with a 100 ns clock, was also implemented in Xilinx Vivado on an Artix-7 FPGA with DSP inference disabled for the multiplier. This is kept only as a cross-check; the ASIC results above are the main results.

| Parameter | Result |
|---|---|
| LUTs / Flip-flops / DSPs | 267 / 40 / 0 |
| WNS | +72.752 ns |
| Critical path (100 ns minus WNS) | 27.248 ns |
| Equivalent Fmax | 36.70 MHz |
| Total / dynamic / static power | 0.092 W / 0.022 W / 0.070 W |

## 📁 Repository Structure

```text
normal_alu_asic/
│
├── rtl/
│   ├── alu_normal.v
│   ├── array_mult_8x8.v
│   ├── restoring_div_8.v
│   ├── alu_normal_wrapper.v        (optional registered wrapper)
│   └── tb_alu_normal.v             (self-checking testbench)
│
├── scripts/
│   ├── synthesize_normal.tcl       (Genus synthesis script)
│   ├── innovus.tcl                 (Innovus place and route script)
│   └── viewDefinition.tcl          (Innovus timing view definition)
│
├── synthesis/
│   ├── alu_normal_netlist.v        (gate-level netlist)
│   ├── alu_normal.sdc              (timing constraints)
│   └── alu_normal.db               (Genus database)
│
├── innovus/
│   └── (saved design, final netlist, layout)
│
├── reports/
│   ├── timing_normal.rpt           (Genus timing)
│   ├── area_normal.rpt             (Genus area)
│   ├── power_normal.rpt            (Genus power)
│   ├── gates_normal.rpt            (Genus cell usage)
│   ├── qor_normal.rpt              (Genus quality of results)
│   ├── timing_innovus_final.rpt    (post-route timing)
│   └── power_innovus_final.rpt     (post-route power)
│
├── screenshots/
│   └── (simulation, Genus and Innovus screenshots used in this README)
│
└── README.md
```

## 📈 Overall Design Results

| Parameter | Result |
|---|---|
| Design | 8-bit ALU (14 operations, 4 flags) |
| RTL Language | Verilog HDL |
| Simulation Tool | Cadence NCLaunch |
| Synthesis Tool | Cadence Genus 21.14 |
| Physical Design Tool | Cadence Innovus 21.15 |
| Technology Node | 90 nm (slow corner, 0.9 V, 125 °C) |
| Standard Cell Area | 3343.227 µm² |
| Number of Cells | 579 |
| WNS (Genus / Innovus) | +81.283 ns / +78.716 ns |
| TNS | 0.000 ns (no violating paths) |
| Total Power (Genus / Innovus) | 25.491 µW / 27.14 µW |
| Core Utilisation | 70% (target) |
| Final Layout | Completed (placed and routed) |

## 🚀 How to Run the Project

### Step 0: Create the folders

```bash
mkdir normal_alu_asic
cd normal_alu_asic
mkdir rtl synthesis innovus reports scripts screenshots
```

Copy the Verilog files into `rtl/` and the Tcl scripts into `scripts/`.

### Step 1: RTL Simulation

1. Open Cadence NCLaunch.
2. Import the Verilog RTL files and `tb_alu_normal.v`.
3. Compile and simulate the design.
4. Verify that every line reports PASS.

### Step 2: RTL Synthesis

```bash
cd scripts
genus -f synthesize_normal.tcl | tee ../reports/genus_run.log
```

This reads the RTL, elaborates `alu_normal`, applies the constraints, runs `syn_generic`, `syn_map` and `syn_opt`, and writes the reports to `reports/` and the netlist, SDC and database to `synthesis/`.

### Step 3: Physical Design

```bash
cd scripts
innovus -init innovus.tcl | tee ../reports/innovus_run.log
```

The script imports the netlist and SDC, creates the floorplan and power plan, places and routes the design, runs the post-route optimisation and the DRC and connectivity checks, and writes the final timing and power reports.

### Step 4: Read the results

```bash
cat ../reports/timing_normal.rpt
cat ../reports/area_normal.rpt
cat ../reports/power_normal.rpt
```

## 📚 Key Learning Outcomes

- Verilog RTL design and hierarchical modules.
- Building arithmetic and logic circuits.
- Functional verification with a self-checking testbench in NCLaunch.
- RTL synthesis and technology mapping in Genus.
- Standard-cell libraries and timing constraints.
- Floorplanning, power planning, placement and routing in Innovus.
- Analysing area, timing and power.
- The complete ASIC RTL-to-GDSII flow.

## 🔮 Future Improvements

- Support signed arithmetic.
- Add rotate and more arithmetic operations.
- Add randomised and exhaustive verification.
- Compare the array multiplier with other multiplier architectures (for example Booth, Wallace tree or Vedic).
- Explore low-power synthesis techniques.
- Compare different technology libraries.
- Improve timing through pipelining and architectural optimisation.
- Complete physical verification and generate the final GDSII.

## 👨‍💻 Author

**Sanket Giribuva**

GitHub: [@Sankettt69](https://github.com/Sankettt69)

⭐ If you find this project useful, consider giving the repository a star!

Thank you for visiting my project!
