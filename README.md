# BabySoC – Gate-Level Simulation and Multi-Corner STA using OpenSTA

## 1. Project Overview

This project implements Gate-Level Simulation (GLS) and multi-corner Static Timing Analysis (STA) on the VSDBabySoC design using Yosys and OpenSTA.

The work includes comparing pre-synthesis RTL and post-synthesis GLS waveforms, analysing timing across 13 PVT corners, applying custom clock constraints, predicting setup and hold slack, and investigating critical timing paths.

### Unique Parameters

| Parameter | Value |
|---|---|
| Clock pin | `pll/CLK` |
| Reference clock period | 10 ns |
| Custom clock period | 10.75 ns |
| Setup uncertainty | 0.20 ns |
| Hold uncertainty | 0.02 ns |
| Focus corner | `ss_n40C_1v35` |
| GLS checkpoint | 69.25 µs |
| PVT corners | 13 |

## 2. Tools and Technologies

- Yosys – RTL synthesis
- OpenSTA – Static Timing Analysis
- GTKWave – Waveform analysis
- SKY130 – Standard-cell library
- Verilog – RTL and gate-level simulation
- Python – Timing graph generation

## 3. Project Directory Structure

```text
gls_sta_task/
│
├── README.md
│
├── images/
│   ├── plot_setup_slack.png
│   ├── plot_hold_slack.png
│   ├── plot_wns.png
│   └── plot_tns.png
├── waveforms/
│   ├── rtl_startup.png
│   ├── gls_startup.png
│   ├── rtl_checkpoint.png
│   └── gls_checkpoint.png
│
├── libs/
│   ├── sky130_fd_sc_hd__tt_025C_1v80.lib
│   ├── sky130_fd_sc_hd__ss_100C_1v60.lib
│   ├── sky130_fd_sc_hd__ss_100C_1v40.lib
│   ├── sky130_fd_sc_hd__ss_n40C_1v76.lib
│   ├── sky130_fd_sc_hd__ss_n40C_1v44.lib
│   ├── sky130_fd_sc_hd__ss_n40C_1v40.lib
│   ├── sky130_fd_sc_hd__ss_n40C_1v35.lib
│   ├── sky130_fd_sc_hd__ss_n40C_1v28.lib
│   ├── sky130_fd_sc_hd__ff_n40C_1v56.lib
│   ├── sky130_fd_sc_hd__ff_n40C_1v65.lib
│   ├── sky130_fd_sc_hd__ff_n40C_1v76.lib
│   ├── sky130_fd_sc_hd__ff_100C_1v65.lib
│   └── sky130_fd_sc_hd__ff_100C_1v95.lib
│
├── reports/
│   ├── ss_n40C_1v35_hold.rpt
│   └── ss_n40C_1v35_setup.rpt
│
├── results/
│   ├── custom_results.csv
│   └── ref_results.csv
│
├── scripts/
│   ├── plot_sta_graphs.py
│   ├── run_sta_custom.tcl
│   ├── run_sta_ref.tcl
│   ├── vsdbabysoc_custom.sdc
│   └── vsdbabysoc_ref.sdc
│
├── src/
│   ├── avsddac_bb.v
│   ├── avsdpll_sta.lib
│   ├── synth.ys
│   ├── vsdbabysoc.gls.v
│   ├── vsdbabysoc.synth.v
│   └── vsdbabysoc_rtl_for_synth.v
│
├── pre_synth_sim.out
├── pre_synth_sim.vcd
├── post_synth_sim.out
├── post_synth_sim.vcd

```

## 4. GLS and STA Flow

<img width="486" height="392" alt="blockdiagram" src="https://github.com/user-attachments/assets/9b12f9ce-a9d9-483b-bb7a-1ea6b5da071a" />

The complete six-page handwritten documentation includes:

- GLS and STA flow diagrams
- Setup and hold slack predictions
- Expected setup-slack graph
- Worst setup and hold timing-path drawings
- Temperature inversion explanation
- Conclusion

### Handwritten Notes – Complete Documentation

<img width="1001" height="1280" alt="page1" src="https://github.com/user-attachments/assets/555097e6-590c-4deb-8340-0868c1ba74a8" />

<img width="984" height="1280" alt="page2" src="https://github.com/user-attachments/assets/17bd8e6b-994b-4fcb-9cef-fd4cb9d4ba7e" />

<img width="884" height="1280" alt="page3" src="https://github.com/user-attachments/assets/780150cf-a3a2-466f-8649-f75188322f2e" />

<img width="884" height="1280" alt="page4" src="https://github.com/user-attachments/assets/3f3d453e-ac73-47b5-9134-838ec8d8a44c" />

<img width="883" height="1280" alt="page5" src="https://github.com/user-attachments/assets/7961d4eb-3241-42b7-870d-b0cf80f86bbe" />

<img width="887" height="1280" alt="page6" src="https://github.com/user-attachments/assets/71fad1e5-4902-4f0c-8cad-0dce1ebc285a" />

<img width="881" height="1280" alt="page7" src="https://github.com/user-attachments/assets/bc50ae6f-f1c8-4df8-9658-9553321242da" />

## 5. Gate-Level Simulation

The VSDBabySoC design was synthesized using Yosys with the `tt_025C_1v80` standard-cell library.

Pre-synthesis RTL and post-synthesis GLS simulations were performed. The waveforms were inspected using GTKWave.

### 5.1 RTL Simulation – Startup

<img width="1920" height="923" alt="rtl_startup_0_500ns" src="https://github.com/user-attachments/assets/1fe62956-93b6-4ec7-bf18-e5e9058d0abd" />

### 5.2 GLS – Startup

<img width="1920" height="923" alt="gls_startup_0_500ns" src="https://github.com/user-attachments/assets/7ba3fcc5-8c22-41a6-b40c-6940c514ca8f" />

At the beginning of simulation, some internal signals show unknown (`X`) values because registers may not yet have received valid initialization or reset values.

### 5.3 RTL Simulation – Checkpoint at 69.25 µs

<img width="1920" height="923" alt="rtl_checkpoint_69_25us" src="https://github.com/user-attachments/assets/e9df46f5-a5a0-430d-bdbb-a53d8bf6d773" />

### 5.4 GLS – Checkpoint at 69.25 µs

<img width="1920" height="923" alt="gls_checkpoint_69_25us" src="https://github.com/user-attachments/assets/7911f83d-45f5-4d59-826d-085c20518ee3" />

### 5.5 RTL vs GLS Comparison

Checkpoint time: **69.25 µs**

| Signal | RTL Simulation | GLS |
|---|---|---|
| `RV_TO_DAC` | `10'h231` | `10'h231` |
| `OUT` | Approximately 1.809677 V | Approximately 1.809677 V |

**Observation:** The required `RV_TO_DAC` and `OUT` signals match between RTL and GLS at the specified checkpoint.

## 6. Reference Static Timing Analysis

The reference SDC contains only the clock constraint:

```tcl
create_clock -name clk -period 10 [get_pins pll/CLK]
```

No additional clock uncertainty or input/output delay constraints are applied.

Reference STA was performed across all 13 PVT corners.

The following timing parameters were recorded:

- Worst setup slack
- Worst hold slack
- Worst Negative Slack (WNS)
- Total Negative Slack (TNS)

### Reference 13-Corner Results

| PVT Corner | Worst Setup Slack (ns) | Worst Hold Slack (ns) | WNS (ns) | TNS |
|---|---:|---:|---:|---:|
| `tt_025C_1v80` | 1.0553 | 0.3096 | 0.0000 | 0.0000 |
| `ss_100C_1v60` | -6.7084 | 0.6420 | -6.7084 | -3041.7749 |
| `ss_100C_1v40` | -14.3104 | 0.9053 | -14.3104 | -8224.8328 |
| `ss_n40C_1v76` | -5.3878 | 0.5038 | -5.3878 | -2407.8523 |
| `ss_n40C_1v44` | -24.1904 | 0.9909 | -24.1904 | -15064.0521 |
| `ss_n40C_1v40` | -29.4877 | 1.1249 | -29.4877 | -18539.4043 |
| `ss_n40C_1v35` | -39.0939 | 1.3475 | -39.0939 | -25131.9223 |
| `ss_n40C_1v28` | -61.3374 | 1.8296 | -61.3374 | -41116.8851 |
| `ff_n40C_1v56` | 0.3267 | 0.2915 | 0.0000 | 0.0000 |
| `ff_n40C_1v65` | 1.7807 | 0.2551 | 0.0000 | 0.0000 |
| `ff_n40C_1v76` | 3.0685 | 0.2243 | 0.0000 | 0.0000 |
| `ff_100C_1v65` | 2.9702 | 0.2491 | 0.0000 | 0.0000 |
| `ff_100C_1v95` | 4.5516 | 0.1960 | 0.0000 | 0.0000 |

## 7. Hand Prediction – Focus Corner

Focus corner: `ss_n40C_1v35`

The setup and hold slack were predicted using the reference STA results.

### Setup Slack Prediction

Reference setup slack = -39.093942 ns

Custom clock period = 10.75 ns

Reference clock period = 10 ns

Setup uncertainty = 0.20 ns

\[
S_{custom}=S_{ref}+(T_{custom}-T_{ref})-U_{setup}
\]

\[
=-39.093942+(10.75-10)-0.20
\]

\[
\boxed{-38.543942\ ns}
\]

### Hold Slack Prediction

Reference hold slack = 1.347522 ns

Hold uncertainty = 0.02 ns

\[
H_{custom}=H_{ref}-U_{hold}
\]

\[
=1.347522-0.02
\]

\[
\boxed{+1.327522\ ns}
\]

The handwritten calculations and expected setup-slack graph are included in the handwritten documentation.

## 8. Custom Static Timing Analysis

The custom SDC uses the following constraints:

```tcl
create_clock -name clk -period 10.75 [get_pins pll/CLK]

set_clock_uncertainty -setup 0.20 [get_clocks clk]

set_clock_uncertainty -hold 0.02 [get_clocks clk]
```

Custom STA was performed across all 13 PVT corners.

### Custom 13-Corner Results

| PVT Corner | Worst Setup Slack (ns) | Worst Hold Slack (ns) | WNS (ns) | TNS |
|---|---:|---:|---:|---:|
| `tt_025C_1v80` | 1.6053 | 0.2896 | 0.0000 | 0.0000 |
| `ss_100C_1v60` | -6.1584 | 0.6220 | -6.1584 | -2609.0632 |
| `ss_100C_1v40` | -13.7604 | 0.8853 | -13.7604 | -7760.1301 |
| `ss_n40C_1v76` | -4.8378 | 0.4838 | -4.8378 | -1996.6938 |
| `ss_n40C_1v44` | -23.6404 | 0.9709 | -23.6404 | -14564.0965 |
| `ss_n40C_1v40` | -28.9377 | 1.1049 | -28.9377 | -18039.4150 |
| `ss_n40C_1v35` | -38.5439 | 1.3275 | -38.5439 | -24632.1058 |
| `ss_n40C_1v28` | -60.7874 | 1.8096 | -60.7874 | -40564.0833 |
| `ff_n40C_1v56` | 0.8767 | 0.2715 | 0.0000 | 0.0000 |
| `ff_n40C_1v65` | 2.3307 | 0.2351 | 0.0000 | 0.0000 |
| `ff_n40C_1v76` | 3.6185 | 0.2043 | 0.0000 | 0.0000 |
| `ff_100C_1v65` | 3.5202 | 0.2291 | 0.0000 | 0.0000 |
| `ff_100C_1v95` | 5.1016 | 0.1760 | 0.0000 | 0.0000 |

## 9. Reference vs Custom STA – Graphical Comparison

Four comparison graphs were generated using the reference and custom STA results.

### Graph 1 – Worst Setup Slack vs PVT Corner

<img width="1650" height="750" alt="plot_setup_slack" src="https://github.com/user-attachments/assets/90e2ce41-65a0-47a5-82dc-cb6f36977edb" />

### Graph 2 – Worst Hold Slack vs PVT Corner

<img width="1650" height="750" alt="plot_hold_slack" src="https://github.com/user-attachments/assets/6b46f5cd-f895-4e7c-bda9-0b0db64aab6d" />

### Graph 3 – WNS vs PVT Corner

<img width="1650" height="750" alt="plot_wns" src="https://github.com/user-attachments/assets/7f513540-1fd9-4521-98c3-3c6d3eeafe65" />

### Graph 4 – TNS vs PVT Corner

<img width="1650" height="750" alt="plot_tns" src="https://github.com/user-attachments/assets/811a9cd7-8021-4ade-b030-dabb0a89042e" />

These graphs compare the reference and custom timing results across all 13 PVT corners.

The custom setup slack improves by 0.55 ns at every corner, while hold slack changes by -0.02 ns due to the applied uncertainty.

## 10. Prediction vs Actual Results

Focus corner: `ss_n40C_1v35`

| Parameter | Predicted | Actual |
|---|---:|---:|
| Setup slack | -38.543942 ns | -38.543939 ns |
| Hold slack | +1.327522 ns | +1.327522 ns |

The predicted and actual timing values closely match.

The setup prediction differs from the actual result by approximately 0.0000031 ns, while the hold prediction differs by approximately 0.0000003 ns.

This close agreement validates the applied setup and hold slack prediction equations for the selected corner.

## 11. Critical Timing Path Analysis

Detailed timing analysis was performed at `ss_n40C_1v35` using OpenSTA.

### 11.1 Worst Setup Path

Command:

```tcl
report_checks -path_delay max -fields {slew cap input_pins fanout}
```

| Parameter | Value |
|---|---|
| Startpoint | `_9980_` |
| Endpoint | `_9165_` |
| Data arrival time | 47.8889 ns |
| Data required time | 9.3450 ns |
| Setup slack | -38.5439 ns |

### 11.2 Worst Hold Path

Command:

```tcl
report_checks -path_delay min -fields {slew cap input_pins fanout}
```

| Parameter | Value |
|---|---|
| Startpoint | `_10088_` |
| Endpoint | `_10087_` |
| Data arrival time | 1.0809 ns |
| Data required time | -0.2466 ns |
| Hold slack | +1.3275 ns |

The handwritten setup and hold path drawings, including their timing details, are available in the handwritten documentation.

## 12. Temperature Inversion Analysis

The custom setup slack was compared at two slow-process PVT corners.

| PVT Corner | Custom Setup Slack |
|---|---:|
| `ss_100C_1v60` | -6.1584 ns |
| `ss_n40C_1v76` | -4.8378 ns |

The `ss_100C_1v60` corner has worse setup slack because its value is more negative.

The difference in setup slack is 1.3206 ns.

In advanced semiconductor technologies, temperature inversion can occur under certain operating conditions. Normally, lower temperature improves carrier mobility. However, increased threshold voltage at lower temperatures can reduce transistor drive strength and increase propagation delay.

In this comparison, the `ss_n40C_1v76` corner has better setup slack. The higher supply voltage appears to provide a timing benefit that outweighs the temperature-related effect.

However, both temperature and supply voltage change simultaneously, so their individual contributions cannot be isolated from this comparison alone.

## 13. Conclusion

RTL and GLS outputs matched at the specified 69.25 µs checkpoint for the observed `RV_TO_DAC` and `OUT` signals.

Reference and custom Static Timing Analysis were performed across all 13 PVT corners using OpenSTA.

The custom clock period and uncertainty constraints were applied successfully. At the selected `ss_n40C_1v35` corner, the predicted setup slack of -38.543942 ns closely matched the actual value of -38.543939 ns. The predicted hold slack of +1.327522 ns also closely matched the actual result of +1.327522 ns.

The multi-corner results demonstrated how process, supply voltage, and temperature variations influence setup and hold timing behaviour.

This project provided practical experience in RTL synthesis, gate-level simulation, timing constraints, multi-corner STA, critical-path analysis, and timing-result visualization.

## 14. References

- [OpenSTA – Static Timing Analysis](https://github.com/The-OpenROAD-Project/OpenSTA)
- [Day 19 – Multi-Corner STA Reference](https://github.com/arunkpv/vsd-hdp/blob/main/docs/Day_19.md)
- [Yosys – Open Synthesis Suite](https://github.com/YosysHQ/yosys)
