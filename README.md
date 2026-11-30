# Intelligent Reflecting Surface (IRS)-Assisted Wireless Networks

![Status](https://img.shields.io/badge/Status-Completed%20Simulation-brightgreen)
![Platform](https://img.shields.io/badge/Platform-MATLAB%20R2026a-red?logo=mathworks&logoColor=white)
![Domain](https://img.shields.io/badge/Domain-6G%20%7C%20Wireless%20Networks-blueviolet)
![Built](https://img.shields.io/badge/Built-Dimensions%20of%20Engineering%20--%201-blue)

> A MATLAB-based Monte Carlo simulation framework that models cascaded Transmitter → IRS → Receiver wireless propagation across pure and mixed Rayleigh/Rician fading channels, statistically characterizing signal amplitude across four propagation stages using Mean, Standard Deviation, Variance, PDF, and CDF.

![IRS System Block Diagram](Block_diagram.png)

## Project Overview & Scope

In dense urban and indoor environments, physical obstacles such as buildings block the direct Line-of-Sight (LOS) path between a Base Station (Tx) and User Equipment (Rx), leaving the receiver with weak, randomly fading power. Intelligent Reflecting Surfaces (IRS) mitigate this by deploying passive reflecting elements that coherently rotate incident signal phases so reflections combine constructively at the receiver.

- **Completed:** 8-week network modeling, mathematical formulation of cascaded Tx–IRS–Rx links, MATLAB simulation across 4 stochastic fading scenarios (Rayleigh–Rayleigh, Rician–Rayleigh, Rayleigh–Rician, and Rician–Rician), and automated PDF/CDF/moment analysis.
- **Measured Performance:** Coherent phase compensation ($\theta_{IRS} = -\angle h_{TI}$) across 32 passive elements boosted mean reflected amplitude to **5.01–5.53**; under dual-LOS (Rician–Rician) conditions, received mean amplitude reached **5.2760** with the lowest variance (**0.0914**), compared to **0.8890** mean and **0.2251** variance under dual-NLOS (Rayleigh–Rayleigh).
- **Purpose:** Bridges theoretical wireless fading models with practical MATLAB Monte Carlo verification for Dimensions of Engineering – 1 (Dept. of ECE, Anurag University).

## System Modeling & Channel Design

- **Transmitter Stage:** Generates $10^5$ QPSK-modulated symbols normalized to unit transmit power ($P_t = 1$).
- **Cascaded Wireless Channels:** Models independent complex fading matrices $h_{TI}$ (Tx → IRS) and $h_{IR}$ (IRS → Rx) across 32 IRS elements under NLOS (Rayleigh) and LOS (Rician) propagation.
- **IRS Phase Control Unit:** Computes exact phase compensation $\theta_{IRS} = -\angle h_{TI}$ with unit reflection amplitude ($\beta = 1$) to coherently align incoming signals before reflection.
- **Receiver & Noise Stage:** Combines all 32 reflected paths at the receiver and injects complex Additive White Gaussian Noise (AWGN) at $\text{SNR} = 20\text{ dB}$.

## System Architecture

```text
[ Information Source ] ──► [ QPSK Transmitter (Pt = 1) ] ──► [ Channel h_TI (Tx → IRS) ]
                                                                          │
                                                                          ▼
                                                     [ 32-Element IRS (θ_IRS = -∠h_TI) ]
                                                                          │
                                                                          ▼
[ Statistical Analysis (PDF / CDF / Mean / Var) ] ◄── [ Receiver + AWGN (20 dB) ] ◄── [ Channel h_IR (IRS → Rx) ]
```

## Simulation Parameters

| Parameter | Value | Specification / Role |
| :--- | :--- | :--- |
| **Modulation** | QPSK | Unit-power normalized baseband symbols ($P_t = 1$) |
| **Number of Symbols ($N_{sym}$)** | $10^5$ | Monte Carlo sample size per simulation run |
| **IRS Elements ($N_{irs}$)** | 32 | Passive phase-shifting reflecting elements |
| **Reflection Amplitude ($\beta$)** | 1 | Ideal lossless passive reflection coefficient |
| **Phase Shift ($\theta_{IRS}$)** | $-\angle h_{TI}$ | Coherent phase compensation at each IRS element |
| **SNR** | 20 dB | Receiver AWGN level ($N_0 = P_t / 10^{\text{SNR}/10}$) |
| **Software Environment** | MATLAB R2026a | Signal generation, channel modeling, and plotting |

## Channel Configurations & Link Mapping

| Simulation | Channel Scenario | Tx → IRS Link ($h_{TI}$) | IRS → Rx Link ($h_{IR}$) | Outage / Fading Profile |
| :---: | :--- | :--- | :--- | :--- |
| **1** | **Rayleigh – Rayleigh** | Scattered (NLOS) | Scattered (NLOS) | Highest variance, far-left CDF (high outage) |
| **2** | **Rician – Rayleigh** | Direct Path (LOS) | Scattered (NLOS) | Moderate amplitude, center-left CDF |
| **3** | **Rayleigh – Rician** | Scattered (NLOS) | Direct Path (LOS) | Moderate amplitude, center-left CDF |
| **4** | **Rician – Rician** | Direct Path (LOS) | Direct Path (LOS) | Highest mean, lowest variance, far-right CDF (lowest outage) |

## Simulation & Analysis Workflow

1. **Signal Generation:** Generates $2 \times 10^5$ random bits, maps them to QPSK symbols, and normalizes average symbol power to 1.
2. **First-Hop Propagation & IRS Reception:** Multiplies transmitted symbols across the $32 \times 10^5$ fading matrix $h_{TI}$ and computes the normalized received envelope at the IRS.
3. **Phase Compensation & Reflection:** Extracts $\angle h_{TI}$, applies $\Gamma_{IRS} = \beta e^{-j\angle h_{TI}}$ to align phases, and combines the coherently reflected signal.
4. **Second-Hop Propagation & AWGN:** Propagates reflected elements through $h_{IR}$, combines paths at the receiver, and adds 20 dB AWGN.
5. **Statistical Characterisation:** Computes Mean, Standard Deviation, Variance, histogram-based PDFs, and empirical CDFs (`ecdf`) across all four propagation stages.

## Experimental Results

### Quantitative Summary Across All 4 Simulations

| Simulation | Channel Scenario | Stage | Mean Value | Std. Deviation | Variance |
| :---: | :--- | :--- | :---: | :---: | :---: |
| **1** | **Rayleigh – Rayleigh** | Transmitter | 1.0000 | 0.0000 | 0.0000 |
| | | Received at IRS | 0.8895 | 0.4639 | 0.2152 |
| | | Reflected by IRS | 5.0149 | 0.4644 | 0.2157 |
| | | Received at Receiver | 0.8890 | 0.4744 | 0.2251 |
| **2** | **Rician – Rayleigh** | Transmitter | 1.0000 | 0.0000 | 0.0000 |
| | | Received at IRS | 5.3966 | 0.2136 | 0.0456 |
| | | Reflected by IRS | 5.5291 | 0.2107 | 0.0444 |
| | | Received at Receiver | 0.8897 | 0.4664 | 0.2176 |
| **3** | **Rayleigh – Rician** | Transmitter | 1.0000 | 0.0000 | 0.0000 |
| | | Received at IRS | 0.8884 | 0.4627 | 0.2141 |
| | | Reflected by IRS | 5.0124 | 0.4617 | 0.2132 |
| | | Received at Receiver | 4.7837 | 0.4951 | 0.2451 |
| **4** | **Rician – Rician** | Transmitter | 1.0000 | 0.0000 | 0.0000 |
| | | Received at IRS | 5.3972 | 0.2132 | 0.0455 |
| | | Reflected by IRS | 5.5297 | 0.2107 | 0.0444 |
| | | Received at Receiver | 5.2760 | 0.3023 | 0.0914 |

### Sample MATLAB Command Window Output (Rayleigh – Rayleigh)

```text
=============================================
 STATISTICAL ANALYSIS OF IRS WIRELESS NETWORK
 Rayleigh Fading Channel
=============================================

(a) TRANSMITTER SIGNAL
Mean               = 1.000000
Standard Deviation = 0.000000
Variance           = 0.000000

(b) SIGNAL RECEIVED AT IRS
Mean               = 0.889500
Standard Deviation = 0.463900
Variance           = 0.215200

(c) SIGNAL TRANSMITTED/REFLECTED BY IRS
Mean               = 5.014900
Standard Deviation = 0.464400
Variance           = 0.215700

(d) SIGNAL RECEIVED AT RECEIVER
Mean               = 0.889000
Standard Deviation = 0.474400
Variance           = 0.225100

Simulation completed successfully.
```

## Setup & Usage

1. Clone the repository or download the `src/` directory.
2. Open **MATLAB** (tested on MATLAB R2026a; requires the Statistics and Machine Learning Toolbox for `ecdf`).
3. Open any simulation script inside `src/` and click **Run**.
4. View the printed statistical parameter table in the Command Window and inspect the generated PDF, CDF, and bar-chart figures.

## Known Limitations & Future Scope

- **Simulation-Only Scope:** Real-world propagation impairments, hardware imperfections, user mobility, and dynamic environmental changes are not captured in the current model.
- **Discrete Phase Quantization:** Future iterations will modify the MATLAB loop to introduce discrete phase shifts (e.g., 1-bit or 2-bit quantization) to mirror physical IRS hardware limits.
- **Channel Estimation & Hardware Prototype:** Exploring practical channel estimation and phase optimization algorithms, followed by a microcontroller-and-sensor hardware testbed to measure real-time reflections and dead-zone elimination.

## Repository Structure

```text
├── src/                        # MATLAB simulation scripts for Rayleigh & Rician fading channels
├── Block_diagram.png           # IRS wireless network & signal processing block diagram
└── README.md                   # Architecture, parameters, and statistical results
```

*Complete academic presentation slides are available upon request.*

## Contributors
- **Varikuppala Srividya** ([@Srividya1089](https://github.com/Srividya1089)) — Channel modeling, MATLAB simulation, statistical analysis, and documentation
