# Two Ray Ground Reflection Propagation Model

A modular MATLAB implementation of the **Two-Ray Ground Reflection Model** for simulating received power versus distance in wireless communication systems. The simulation compares the exact phasor-based model against the piecewise approximation across three distance regions, applied to a **WiFi (IEEE 802.11n)** system at 2.4 GHz.

---

## Repository Structure

```
├── src/
│   ├── Two_Ray_Ground_Main.m     # Main script — parameters, calls functions, plots
│   ├── TwoRayModel_Exact.m       # Exact two-ray model function
│   └── TwoRayModel_Approx.m      # Piecewise approximation function (Table 2.1)
├── Results/
│   └── ...                       # Output plots
└── README.md
```

---

## Background

The **Friis model** accounts only for the direct line-of-sight (LOS) path between transmitter and receiver. In reality, over flat terrain, a second ray reflected from the ground surface also reaches the receiver. The **Two-Ray Ground Reflection Model** adds this reflected component, making it significantly more accurate for outdoor and long-distance links.

The received signal is the superposition of two components:

- **LOS ray** — travels directly from transmitter to receiver
- **Reflected ray** — bounces off the ground surface before reaching the receiver

These two rays arrive with a phase difference, causing **constructive or destructive interference** depending on the separation distance. For this reason the model is also referred to as the **two-ray interference model**.

---

## Model Equations

### Path Distances

$$d_{los} = \sqrt{d^2 + (h_t - h_r)^2}$$

$$d_{ref} = \sqrt{d^2 + (h_t + h_r)^2}$$

### Phase Difference

$$\phi = \frac{2\pi(d_{ref} - d_{los})}{\lambda}$$

### Exact Received Power

$$P_r = P_t \left[\frac{\lambda}{4\pi}\right]^2 \left| \frac{\sqrt{G_{los}}}{d_{los}} + R\frac{\sqrt{G_{ref}}}{d_{ref}}e^{-j\phi} \right|^2$$

| Symbol | Description |
|---|---|
| $P_t$ | Transmitted power (W) |
| $\lambda = c/f$ | Wavelength (m) |
| $h_t,\ h_r$ | Transmitter / Receiver antenna height (m) |
| $G_{los}$ | Combined antenna gain along LOS path (linear) |
| $G_{ref}$ | Combined antenna gain along reflected path (linear) |
| $R$ | Ground reflection coefficient (−1 for perfect ground) |

---

## Piecewise Approximation (Table 2.1)

For large-scale analysis, the received power can be approximated using three distance regions defined by the transmitter height $h_t$ and the critical distance $d_c$:

$$d_c = \frac{4 h_t h_r}{\lambda}$$

| Region | Condition | Power Fall-off | Approximation |
|---|---|---|---|
| Near field | $d < h_t$ | Almost flat | $P_r \approx \frac{P_t K}{d^2 + h_t^2}$ |
| Mid field | $h_t \leq d \leq d_c$ | −20 dB/decade | $P_r \approx \frac{P_t K}{d^2}$ |
| Far field | $d > d_c$ | −40 dB/decade | $P_r \approx \frac{P_t K}{d^4}$ |

Where the constant factor $K$ is defined per region as shown in Table 2.1 of the lab sheet.

---

## System Parameters (Task 2 — WiFi IEEE 802.11n)

| Parameter | Value |
|---|---|
| Frequency | 2.4 GHz |
| Transmitted Power | 1 mW (0 dBm) |
| Transmitter Height $h_t$ | 50 m |
| Receiver Height $h_r$ | 2 m |
| LOS Antenna Gain $G_{los}$ | 3 dBi |
| Reflected Antenna Gain $G_{ref}$ | 0 dBi |
| Reflection Coefficient $R$ | −1 (perfect ground) |
| System Losses $L$ | 1 (no loss) |
| Distance Range | 0.1 – 100,000 m |

---

## Code Structure

The simulation is split into three separate files for modularity and reusability:

### TwoRayModel_Exact.m
Implements the full phasor equation. Takes system parameters and a distance array as inputs and returns the received power in dBm. Contains no plotting or parameter definitions — pure computation only.

```matlab
Pr_dBm = TwoRayModel_Exact(Pt_W, G_los, G_ref, R, lambda, ht, hr, d)
```

### TwoRayModel_Approx.m
Implements the three-region piecewise approximation from Table 2.1. Internally computes the critical distance $d_c$ and selects the correct formula per distance point.

```matlab
Pr_dBm = TwoRayModel_Approx(Pt_W, G_los, G_ref, lambda, ht, hr, L, d)
```

### Two_Ray_Ground_Main.m
The main entry point. Defines all system parameters, calls both functions, and produces the comparison plot with $h_t$ and $d_c$ marked as vertical reference lines.

---

## Getting Started

### Requirements
- MATLAB R2018b or later
- No additional toolboxes required

### Running the Simulation

1. Clone the repository:
```bash
git clone https://github.com/your-username/Two-Ray-Ground-Reflection-Model.git
cd Two-Ray-Ground-Reflection-Model
```

2. Open MATLAB and navigate to `src/`:
```matlab
cd src
```

3. Run the main script:
```matlab
Two_Ray_Ground_Main
```

The plot will appear comparing the exact model and the approximation, with vertical markers at $h_t$ and $d_c$.

---

## Results

The output plot shows received power in dBm versus distance on a semi-logarithmic axis.

Key observations:
- The **exact model** produces visible interference ripples (constructive and destructive) between $h_t$ and $d_c$ due to the phase difference between the LOS and reflected rays.
- The **approximation** smooths over these ripples and closely tracks the envelope of the exact model.
- Beyond the critical distance $d_c$, both models converge to a **−40 dB/decade** fall-off, which is significantly steeper than free space (−20 dB/decade), reflecting the destructive effect of ground reflection at large distances.
- Below $h_t$, the received power is nearly flat as both rays arrive with almost equal path lengths.

---

## Verification

To verify the implementation before switching to Task 2 parameters, test with the following reference parameters (matching the hint figure in the lab sheet):

| Parameter | Verification Value |
|---|---|
| Frequency | 900 MHz |
| $h_t$ | 50 m |
| $h_r$ | 2 m |
| $P_t$ | 1 dBm |
| $G_{los} = G_{ref}$ | 1 (0 dBi) |
| Distance | 0.1 to $10^5$ m |

The plot should show the characteristic ripple pattern between $h_t$ and $d_c$ followed by a clean −40 dB/decade slope beyond $d_c$.

---

## License

This project is released for academic and educational use. Feel free to use, modify, and share with attribution.
