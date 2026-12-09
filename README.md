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
BabySoC-GLS-Multi-Corner-STA/
│
├── README.md
│
├── Handwritten/
│   └── BabySoc gls and sta.pdf
│
├── images/
│   ├── reference_13_corners.png
│   ├── custom_13_corners.png
│   ├── setup_slack_comparison.png
│   ├── hold_slack_comparison.png
│   ├── wns_comparison.png
│   └── tns_comparison.png
│
├── waveforms/
│   ├── rtl_startup.png
│   ├── gls_startup.png
│   ├── rtl_checkpoint.png
│   └── gls_checkpoint.png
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
└── src/
    ├── avsddac_bb.v
    ├── avsdpll_sta.lib
    ├── synth.ys
    ├── vsdbabysoc.gls.v
    ├── vsdbabysoc.synth.v
    └── vsdbabysoc_rtl_for_synth.v
```

## 4. GLS and STA Flow

<img width="1600" height="1366" alt="Block diagram" src="https://github.com/user-attachments/assets/f6bb0b67-2fae-4595-a670-76ee9958a11d" />

The complete six-page handwritten documentation includes:

- GLS and STA flow diagrams
- Setup and hold slack predictions
- Expected setup-slack graph
- Worst setup and hold timing-path drawings
- Temperature inversion explanation
- Conclusion

**Handwritten Notes – Complete PDF**

<img width="870" height="1280" alt="page1" src="https://github.com/user-attachments/assets/bd41a29b-501e-4fc0-bbcc-91aef3fecdf2" />

<img width="828" height="1280" alt="page 2" src="https://github.com/user-attachments/assets/4a0d4a79-a725-4d55-a4d1-b1860924327c" />

<img width="865" height="1280" alt="page 3" src="https://github.com/user-attachments/assets/a0842446-2fd8-47b2-b7a7-1e5854996aa9" />

<img width="870" height="1280" alt="page 4" src="https://github.com/user-attachments/assets/63cb46c0-11a8-417a-9823-3409528d326e" />

<img width="876" height="1280" alt="page 5" src="https://github.com/user-attachments/assets/3c0cef8b-5658-4c78-9c9c-e52c3d3f29e9" />

<img width="897" height="1280" alt="page 6" src="https://github.com/user-attachments/assets/ebe3ec7f-87c5-4645-b8a2-1003b38bf79e" />


## 5. Gate-Level Simulation

The VSDBabySoC design was synthesized using Yosys with the `tt_025C_1v80` standard-cell library.

Pre-synthesis RTL and post-synthesis GLS simulations were performed. The waveforms were inspected using GTKWave.

### 5.1 RTL Simulation – Startup

<img width="1920" height="923" alt="rtl_startup_0_500ns" src="https://github.com/user-attachments/assets/efce8279-5857-44fa-acf5-1381a999f089" />

### 5.2 GLS – Startup

<img width="1920" height="923" alt="gls_startup_0_500ns" src="https://github.com/user-attachments/assets/b37b8ff9-8721-4e2a-9b7f-54014f36e903" />

At the beginning of simulation, some internal signals show unknown (`X`) values because registers may not yet have received valid initialization or reset values.

### 5.3 RTL Simulation – Checkpoint at 69.25 µs

<img width="1920" height="923" alt="rtl_checkpoint_69_25us" src="https://github.com/user-attachments/assets/a2050a6b-bc9f-4c96-96a5-a836fda4458b" />

### 5.4 GLS – Checkpoint at 69.25 µs

<img width="1920" height="923" alt="gls_checkpoint_69_25us" src="https://github.com/user-attachments/assets/8f7f72af-6242-4ded-ae32-aed5280b7d5b" />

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
create_clock -name core_clock -period 10 [get_pins pll/CLK]
```

No additional clock uncertainty or input/output delay constraints are applied.

Reference STA was performed across all 13 PVT corners.

The following timing parameters were recorded:

- Worst setup slack
- Worst hold slack
- Worst Negative Slack (WNS)
- Total Negative Slack (TNS)

### Reference 13-Corner Results

<img width="1920" height="923" alt="reference_13_corners" src="https://github.com/user-attachments/assets/a4aaaf45-6609-48d3-b3e5-3d1d84daf9b0" />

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

The handwritten calculations and expected setup-slack graph are included in the six-page handwritten PDF.

## 8. Custom Static Timing Analysis

The custom SDC uses the following constraints:

```tcl
create_clock -name core_clock -period 10.75 [get_pins pll/CLK]

set_clock_uncertainty -setup 0.20 [get_clocks core_clock]

set_clock_uncertainty -hold 0.02 [get_clocks core_clock]
```

Custom STA was performed across all 13 PVT corners.

### Custom 13-Corner Results

<img width="1920" height="923" alt="custom_13_corners" src="https://github.com/user-attachments/assets/918632ce-3bc2-4b5c-972f-c49e1d7acf6e" />

## 9. Reference vs Custom STA – Graphical Comparison

Four comparison graphs were generated using the reference and custom STA results.

### Graph 1 – Worst Setup Slack vs PVT Corner

<img width="1920" height="923" alt="plot_setup_slack" src="https://github.com/user-attachments/assets/f648a5e8-c3be-4583-b64d-a389bca21854" />

### Graph 2 – Worst Hold Slack vs PVT Corner

<img width="1920" height="923" alt="plot_hold_slack" src="https://github.com/user-attachments/assets/08864030-ebae-43da-ae9e-fdc4f2615a4a" />

### Graph 3 – WNS vs PVT Corner

<img width="1920" height="923" alt="plot_wns" src="https://github.com/user-attachments/assets/4bd4b5b0-4da6-4b2c-892a-7c3a2e8f82ba" />

### Graph 4 – TNS vs PVT Corner

<img width="1920" height="923" alt="plot_tns" src="https://github.com/user-attachments/assets/8a6baacb-9382-4a6f-986b-496c2babcf5b" />

These graphs compare the reference and custom timing results across all 13 PVT corners.

## 10. Prediction vs Actual Results

Focus corner: `ss_n40C_1v35`

| Parameter | Predicted | Actual |
|---|---:|---:|
| Setup slack | -38.543942 ns | -38.543939 ns |
| Hold slack | +1.327522 ns | +1.327522 ns |

The predicted and actual timing values closely match.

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

The handwritten setup and hold path drawings, including their timing details, are available in the handwritten documentation PDF.

## 12. Temperature Inversion Analysis

The custom setup slack was compared at two PVT corners.

| PVT Corner | Custom Setup Slack |
|---|---:|
| `ss_100C_1v60` | -6.158359 ns |
| `ss_n40C_1v28` | -60.787444 ns |

The `ss_n40C_1v28` corner has worse setup slack.

At low temperatures, increased threshold voltage under certain operating conditions can reduce transistor drive strength and increase propagation delay. The lower supply voltage also contributes to slower operation.

The combined effects of temperature and supply voltage influence the timing performance.

## 13. Conclusion

RTL and GLS outputs matched at the specified checkpoint. STA was performed across 13 PVT corners, and predicted slack closely matched actual results. The analysis demonstrated the impact of PVT variations on timing performance.

## 14. References

- [OpenSTA – Static Timing Analysis](https://github.com/The-OpenROAD-Project/OpenSTA)
- [Day 19 – Multi-Corner STA Reference](https://github.com/arunkpv/vsd-hdp/blob/main/docs/Day_19.md)
- [Yosys – Open Synthesis Suite](https://github.com/YosysHQ/yosys)
