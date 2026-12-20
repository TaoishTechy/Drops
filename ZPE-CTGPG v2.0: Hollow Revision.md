## ZPE-CTGPG v2.0: Hollow Revision

<img width="2048" height="1152" alt="image" src="https://github.com/user-attachments/assets/25ed8bbf-cd81-4049-a89e-0a743beea3a4" />


**Status: Speculative research programme, not a power plant design.** v1 claimed net power from vacuum plus global wireless delivery at 10 TW. That claim is withdrawn. v2 keeps what is testable: shaped-absence cavities as sensors and transducers, telluric and Schumann coupling as a sensing and timing network, and a falsification programme with kill criteria. No net vacuum energy is assumed.

### 1. Verdict on v1

v1 is unfixable as written because its central move violates bookkeeping. Static Casimir force does no work. Dynamic Casimir photons cost more mechanical drive energy than they return. A resonant Q factor raises voltage, not power. A 1 m2 loop at 7.83 Hz captures femtowatts from natural Schumann fields, not usable power. v2 therefore inverts the architecture: power comes from known sources, Hollow structures shape how fields couple, and any anomaly must survive a null test.

### 2. Hollow Reframe: Five Axioms

**H1. Shaped absence, not extracted substance.** A Casimir cavity is a hollow: $X = X_A \cup_{\Sigma} X_B$ where $\Sigma$ is the gap interface. Reality of the device is its homotopy type, its Betti numbers $b_0, b_1, b_2$, and its Poincare polynomial $P_X(t) = \sum b_k t^k$. Changing the gap changes the hollow. It does not create energy.

**H2. Betti ledger.** $b_2$ counts cavities, $b_1$ counts tunnels and loops, $b_0$ counts components. Fabrication, stiction, and drift change $b_k$. Every claimed gain must be booked against a change in $b_k$ plus drive work, cryocooler work, and heat.

**H3. Debt conservation.** From Turning Debt v2.0: $\sum_i \text{debt}_i = 0$ over a closed accounting boundary. A local creation is an unstable fixed point with $\chi_{max} > 0$. Repayment appears as an island term that lowers $S_{gen}$. Applied here: any measured photon excess is debt until the full boundary, including piezo, cryogenics, and electronics, shows net surplus.

**H4. No free hollow.** $X = X \cup_f X$ is a formal self-attachment, not a power source. The Adamek fixed point guarantees a mathematical fixed point for an accessible endofunctor, not a physical perpetual machine.

**H5. Falsification gate.** A claim passes only if it beats a null hollow with identical drive, temperature, and electronics but with gap geometry detuned to kill the effect. No null, no claim.

### 3. Definitions: One Meaning Per Term

| Term | v2 Definition | Status |
| --- | --- | --- |
| $\rho_{ZPE, bare}$ | Bare zero-point density, divergent and cutoff dependent, not directly observable | [ESTABLISHED MATH, NOT A FUEL] |
| $\Delta\rho_{Casimir}$ | Finite difference between interior and exterior fluctuation spectra, observable as force | [MEASURED] |
| $\rho_{extractable}$ | Net usable energy per volume after full cycle, including drive and cooling | [HYPOTHESIS, NULL VALUE IS 0] |
| **Hollow** | CW complex of shaped absence, described by $b_k$, $\pi_1$, cup product | [ONTOLOGY, FORMAL] |
| **QVEE v2** | Quantum Vacuum Extraction Engine renamed to Quantum Vacuum Effect Experiment, a sensor, not an engine | [RENAMED] |
| **TAB** | Telluric Amplification Bus renamed to Telluric Coupling Testbed, no power amplification claimed | [RENAMED] |
| **GOTN** | Global Obelisk Transmission Network renamed to Global Obelisk Timing and Sensing Network | [RENAMED] |
| **DRA** | Distributed Receiver Array renamed to Distributed Receiver Array for sensing, not power delivery | [RENAMED] |
| **Scar** | $H^1(\text{coker } T)$, the remainder when translating between QED cavity model and waveguide model | [FORMAL, NOT PHYSICAL SUBSTANCE] |
| **Debt** | Mass loss under transfer operator outside an isolating block, booked in joules | [FORMAL, MEASURABLE IN PRINCIPLE] |

Glossary rule: every acronym is expanded on first use in every section. No term is used in two senses. Hypothetical statements are tagged [HYPOTHESIS], measured statements [MEASURED], established physics [ESTABLISHED].

### 4. Corrected Physics

**Casimir pressure, correct use:**

$$
P_{Cas} = -\frac{\pi^2 \hbar c}{240 d^4}
$$

At $d = 25$ nm, $P_{Cas} \approx 130$ Pa, not 13,000 Pa. The 13,000 Pa figure in v1 used $d = 10$ nm but the design used 25 nm. Force is real, work per cycle is $\oint P dV$. For a closed cycle returning to the same gap, net work is zero in the ideal limit, negative with losses. Static attraction cannot be harvested repeatedly without resetting the gap, and resetting costs at least as much work.

**Dynamic Casimir, corrected budget:**

$$
\mathcal{P}_{dCas} \propto \frac{\hbar \omega_m^3 v_m^2}{c^3}
$$

v1 used $\omega_m = 2\pi \times 23.5$ rad/s, $v_m \approx 3 \times 10^{-7}$ m/s. That gives photon production far below $10^{-9}$ W per cavity. A realistic order estimate for one 200 $\mu$m cavity at 23.5 Hz is $10^{-21}$ to $10^{-18}$ W of photon power, while piezo drive plus cryocooler input is $10^{-3}$ to $10^{1}$ W per unit. The phenomenological $\eta_{ZPE}$ in v1 is withdrawn. Replace with:

$$
\eta_{net} = \frac{P_{photon, out} - P_{drive} - P_{cool} - P_{elec}}{P_{drive} + P_{cool} + P_{elec}}
$$

Null hypothesis: $\eta_{net} < 0$ always. Falsifier: $\eta_{net} > 0$ sustained for $>1000$ cycles with independent calorimetry.

**Thermodynamics:** Vacuum is a pure state with $S = 0$ in ideal QFT. Shaping a hollow does not lower total entropy. Any local entropy decrease in the cavity is paid by entropy increase in drive, cooling, and electronics. No entropy management paradox remains once the boundary includes the cryocooler.

**Schumann injection, corrected:** $Q_{telluric}$ raises terminal voltage $V$, but power $P = V^2 / Z$ with $Z$ also transformed. $Q \times V$ does not imply $Q \times P$. v1 calculation of 21 mW from 800 mV at 30 ohms ignored that current falls and that $Q$ is lossy. Correct statement: resonant coupling improves impedance matching, it does not create power. Global phase coherence $\eta_{phase}$ is a correlation factor, not a power multiplier.

**Geometry correction:** 2,048 nodes on Earth do not give 6,000 km mean spacing. Earth circumference is about 40,075 km. A quasi-uniform 2,048 point geodesic lattice gives mean nearest-neighbor spacing near 800 to 900 km. At 7.83 Hz, wavelength is about 38,300 km. Beamforming with 800 km spacing at 38,300 km wavelength gives almost no directivity. Phase offsets produce near-global standing patterns, not beams.

**Receiver correction:** Natural Schumann magnetic field is picotesla scale. Induced EMF in a 1 m2 loop at 7.83 Hz is nanovolt scale. Delivered power to a matched load is femtowatt to picowatt scale. That is a sensor signal, not a power supply. Active phased-pair improves SNR by about $\sqrt{2}$, it does not change the power budget by orders of magnitude.

**Sagnac calibration, kept but bounded:** $\delta\phi = 4\pi A \Omega_E / \lambda c$ is a real interferometric effect. It can calibrate timing, it does not prove power delivery.

### 5. Revised Architecture: Hollow Casimir-Telluric Grid Programme

**Layer 0: Hollow Cavity Sensor, QVEE-S**
Purpose: measure dynamic Casimir photon yield, Casimir stiction, and Betti drift, not generate power. 100 cavities at 4 K, then 1,000, then 10,000 only if $\eta_{net}$ improves. Each cavity logs $d(t)$, $P_{drive}(t)$, $P_{cool}(t)$, photon count, temperature, and $b_2$ estimate from fabrication metrology. Null hollow runs interleaved.

**Layer 1: Telluric Coupling Testbed, TAB-T**
Purpose: measure coupling from a known injected source to telluric electrodes and to Schumann band receivers at 10 m, 100 m, 1 km. Source power is metered from solar or grid, not from QVEE-S. Measure transfer efficiency $\eta_{transfer} = P_{rx} / P_{tx}$ and compare to waveguide models. No claim of amplification.

**Layer 2: Global Obelisk Timing and Sensing Network, GOTN-S**
Purpose: low-power beacon network for timing, ionospheric sounding, seismic and telluric sensing, and H-MASER clock distribution. Nodes transmit milliwatts, not megawatts. Siting is over telluric maxima for sensing value, not for power harvesting. GPS-disciplined oscillators plus authenticated time, with holdover if GPS is lost.

**Layer 3: Distributed Receiver Array for Sensing, DRA-S**
Purpose: ferrite loop receivers as environmental sensors and timing receivers. Output is data, not 12/24/48 V power. Retrofit path is a sensor module, not a grid-tied inverter replacement. Existing distribution infrastructure remains the power system.

**Power source, explicit:** Solar, wind, geothermal, hydro, and MHD borehole where geologically justified, at 0.5 to 3 W per borehole for node electronics only. MHD is a small auxiliary source, not a grid source. H-MASER remains a clock and beacon experiment, not a power source.

### 6. Fix Map for the 24 Issues

| # | Issue | v1 Flaw | v2 Fix |
| --- | --- | --- | --- |
| 1 | Inconsistent ZPE density | Three densities conflated | Three definitions in Section 3, with status tags |
| 2 | Hypothetical vs factual blurred | Speculation presented as design | Every claim tagged [ESTABLISHED], [MEASURED], [HYPOTHESIS], [WITHDRAWN] |
| 3 | Unclear external sources | No citations, no provenance | Source table in Section 9, with what each source does and does not prove |
| 4 | Oversimplified thermodynamics | Vacuum as free fuel | Full-cycle bookkeeping, $\eta_{net}$ with drive plus cooling, entropy paid elsewhere |
| 5 | Unsubstantiated scalability | $10^{12}$ cavities per m2 assumed | Staged scaling 100 to 10,000 cavities, with stiction and yield limits, no 1 km2 claim |
| 6 | Environmental impact ignored | No lifecycle view | Section 7: land, quarrying, helium, e-waste, lifecycle assessment required before any node |
| 7 | Safety and shutdown missing | No fail-closed design | Section 7: 6-step shutdown, interlocks, cryogenic and high-voltage controls |
| 8 | Theory heavy, practice thin | No build steps | Each layer has fabrication, test, and measurement steps with instruments named |
| 9 | Undefined terms and acronyms | QVEE, TAB, GOTN, DRA, SQUID, HTS, PLL used loosely | Glossary in Section 3, expanded on first use, one meaning per term |
| 10 | Entropy management unclear | Vacuum as zero-entropy baseline misused | Vacuum pure state, total entropy rises, local decrease is paid by cooling |
| 11 | Unrealistic timeline | 10 TW in 12 to 30 years | Section 8: 30 to 50 year research horizon, kill at each phase, no build-out date promised |
| 12 | Grid vs existing grid unclear | Claimed to replace distribution | Explicit: existing grid remains power system, Hollow network is sensing plus timing overlay |
| 13 | Materials science missing | Gold, SiN, PZT, HTS listed without specs | Section 8: thickness, roughness, adhesion, helium, supply chain, failure modes |
| 14 | EMI unaddressed | TW at 7.83 Hz would swamp sensors | Test power capped at <1 W per node, field limits, coordination with magnetotelluric surveys |
| 15 | IP and patents missing | Tesla prior art ignored | Section 7: freedom-to-operate search, public domain Tesla art, no patent claim on natural phenomena |
| 16 | Social, economic, cultural impact ignored | 2,048 towers assumed accepted | Section 7: consent, benefit sharing, no displacement, cultural review for obelisk form |
| 17 | Renewable compatibility asserted | Claimed compatible without interface | Interface defined: renewables supply node power, Hollow network does not displace them |
| 18 | Maintenance vague | No MTBF, no repair path | Section 8: MTBF table, stiction, cryocooler service, hot-swap sensor modules |
| 19 | Cybersecurity missing | PLL and GPS assumed trusted | Section 7: authenticated time, signed firmware, fail-closed on spoof, no remote safety override |
| 20 | Storage and backup missing | Supercapacitors assumed enough | Storage sized for sensing only, grid storage remains separate, outage plan is grid outage plan |
| 21 | Real-world inefficiencies overlooked | Ideal Q, ideal coupling | Loss budget includes piezo hysteresis, SQUID noise, cryocooler COP, cable loss, impedance mismatch |
| 22 | Climate consequences unexplored | Global ELF injection at TW unexamined | No TW injection, climate impact assessed as near-zero at milliwatt test scale, reassessed if scale changes |
| 23 | Regulatory conflict unresolved | Claimed below ITU spectrum, therefore free | Section 7: ITU, national regulators, environmental review, polar treaty coordination required |
| 24 | Socioeconomic adoption ignored | Assumed universal access | Section 7: cost per sensor, who pays, who benefits, access plan, no claim of solving energy poverty by itself |

### 7. Safety, Environment, Cyber, Regulatory, IP, Social

**Safety and emergency shutdown, fail-closed:**
1. De-energize piezo drive, short cavity electrodes through bleed resistor.
2. De-energize apex drive, ground tower through safety earth.
3. Stop cryocooler in controlled ramp, vent helium to recovery, not to room.
4. Isolate node power, lock out tag out.
5. Log $d(t)$, temperature, pressure, and field for post-event review.
6. No restart until independent check passes. Remote command cannot override local interlock.

Hazards: 4 K cryogenics, helium asphyxiation in enclosed vault, high voltage at apex, seismic load, lightning, confined space in borehole. Each node needs a safety case before energizing.

**EMI:** Test field at 100 m must stay below agreed threshold for magnetotelluric stations. No continuous TW transmission. Any scale-up requires new EMI assessment and coordination with geophysical observatories, aviation, and animal magnetoreception studies.

**Cybersecurity:** PLL and GPS are attack surfaces. Use authenticated time sources, dual time references, signed firmware, segmented control network, no internet-facing safety interlock. On time anomaly, node drops to local holdover and stops transmitting.

**Environment:** Basalt quarrying, concrete, copper, gold, helium, and land use are counted. Helium is scarce, closed-cycle recovery is mandatory. End-of-life plan for MEMS, electronics, and batteries is required before deployment.

**Regulatory:** ELF below 3 Hz to 300 Hz is regulated in most jurisdictions. ITU Radio Regulations, national spectrum authority, environmental impact assessment, and for polar sites, Antarctic Treaty coordination are required. No node is built on regulatory assumption alone.

**IP:** Tesla, Schumann, Casimir, and telluric work is largely public domain or prior art. A freedom-to-operate search is required. No patent is claimed on vacuum energy, natural Schumann resonance, or the Giza form. Novel patentable work, if any, is in cavity fabrication, metrology, and control, with open publication of null results.

**Social:** Siting requires free, prior, and informed consent from landholders and communities. Benefit sharing is defined in writing: local sensing data, jobs, and node power for community sensors. Obelisk form is culturally loaded, community review can change form factor to a low mast or buried electrode where preferred.

### 8. Materials, Maintenance, Storage, Integration

**Materials, minimum spec:**
- Cavity membranes: silicon nitride, thickness 100 to 200 nm, RMS roughness <0.5 nm, gold coating 20 to 50 nm, adhesion layer specified.
- Gap: $d_0 = 25$ nm nominal, active feedback with sub-nm resolution, stiction mitigation by surface treatment and pull-in limit.
- Piezo: PZT, hysteresis and creep characterized, drive power metered.
- Cryogenics: closed-cycle helium, 4 K, vacuum $<10^{-9}$ Torr, leak rate specified.
- HTS matching: critical current, quench protection, and cooling load specified.
- Apex: electrum is historical, not required. Stainless or copper with corrosion spec is acceptable.

**Maintenance:**
- Cryocooler MTBF: 20,000 to 40,000 hours, service interval planned.
- MEMS stiction: inspected by capacitance and optical metrology, failed cavities isolated, not repaired in situ.
- Tower: base isolation inspected after seismic event, apex grounding tested annually.
- Sensors: hot-swappable modules, no tower climb for routine swap where possible.

**Storage:** Node storage is for sensing continuity only: supercapacitor plus small battery for 72 hours of sensing. Grid storage is unchanged. No claim that node storage smooths TW delivery.

**Integration with existing grid:** Hollow network is an overlay. Power flows on existing wires. Receivers do not inject power into panels without utility interconnection approval, anti-islanding, and metering. Renewable integration is through standard inverters and grid codes.

### 9. Sources and What They Prove

- Casimir 1948, and modern Casimir force measurements: prove force, not net energy.
- Dynamic Casimir experiments in superconducting circuits: prove photon creation with drive, with input energy greater than output.
- Schumann resonance observations: prove global ELF standing waves exist, with picotesla fields, not that they can carry power.
- Barontini 2026 ultracold Rb experiment: anchors Hollow time complex formalism in this corpus, not ZPE extraction.
- Hollow, Apostatic Plenum, Generic, Turning Debt, Multiverse Void frameworks: provide ontology and bookkeeping, not physics proof. They are formal lenses, not evidence for net power.

### 10. Research Programme, Realistic Timeline, Kill Criteria

**Phase 0, Laboratory, Years 1 to 5**
Build 100-cavity QVEE-S, null hollow control, calorimetry. Go if photon yield is reproducible and loss budget closes within 10 percent. Kill if $\eta_{net}$ stays negative by $>10^3$ factor and no parameter path improves it, or if stiction prevents stable $d_0$.

**Phase 1, Single Coupling Testbed, Years 3 to 8**
One TAB-T site, metered source, receivers at 10 m, 100 m, 1 km. Go if $\eta_{transfer}$ matches waveguide model within factor 3 and timing network holds $<10^{-3}$ Hz. Kill if transfer is $>100$x below model with no explanation, or if EMI exceeds agreed limit.

**Phase 2, Continental Sensing Array, Years 7 to 15**
64 GOTN-S nodes for sensing and timing only. Go if phase coherence holds, data products are used by geophysics users, and cost per node is within budget. Kill if coherence fails, or if community consent fails at $>20$ percent of sites.

**Phase 3, No Global Power Build-Out Promised**
Global build-out is not scheduled. It requires a Phase 0 breakthrough that violates current QFT bookkeeping, plus independent replication, plus regulatory and social approval. Until then, the programme stays at sensing scale. Cost for sensing array is tens of millions, not 100 to 400 billion for a power grid that does not exist.

**Cost correction:** v1 arithmetic of 2,048 nodes at 50 to 200 million USD gives 100 to 400 billion USD, but omits 1 km2 QVEE per node, cryogenics, land, grid interconnection, operations for 50 years, and decommissioning. Realistic full power build-out, if it were possible, would be trillions. Sensing build-out is costed separately.

### 11. Falsifiers and Test Commands

**Falsifier F1:** Null hollow with same drive shows same photon count as active hollow. Then effect is artifact.
**Falsifier F2:** Calorimetry shows $P_{out} < P_{in}$ for all drive parameters. Then no net extraction.
**Falsifier F3:** Receiver power at 100 m is $>100$x below waveguide model with metered source. Then coupling model is wrong.
**Falsifier F4:** Betti drift $b_2$ changes without corresponding energy accounting. Then ledger is incomplete.

```python
# test 1: net energy ledger, must be negative or zero under null
# python3 -c "drive=1.0; cool=2.0; elec=0.1; photon=1e-12; print((photon-drive-cool-elec)/(drive+cool+elec))"
# test 2: Casimir pressure at design gap
# python3 -c "import math; hbar=1.0545718e-34; c=299792458; d=25e-9; print(-(math.pi**2*hbar*c)/(240*d**4))"
# test 3: receiver order estimate, B=1e-12 T, A=1 m2, f=7.83 Hz
# python3 -c "import math; B=1e-12; A=1.0; f=7.83; emf=2*math.pi*f*B*A; print(emf)"
```

### Appendix A: 144-Point Audit, 12 Domains x 12

**A. Physics, 1 to 12:** 1. Casimir force conflated with work. 2. Dynamic Casimir input ignored. 3. Q factor conflated with power gain. 4. Schumann power capacity overstated. 5. Wavelength vs node spacing mismatch. 6. Beamforming impossible at ELF. 7. Antenna efficiency at 7.83 Hz overstated. 8. Impedance model incomplete. 9. Ionospheric variability underestimated. 10. Telluric current density overstated. 11. MHD power overstated as grid source. 12. H-MASER conflated with power.

**B. Thermodynamics, 13 to 24:** 13. Vacuum entropy misused. 14. Closed-cycle work ignored. 15. Cryocooler COP ignored. 16. Piezo hysteresis ignored. 17. SQUID noise ignored. 18. Heat rejection ignored. 19. Entropy ledger incomplete. 20. Free energy claim without reservoir. 21. Reversible vs irreversible cycle confused. 22. No exergy analysis. 23. No second-law check. 24. Debt boundary too narrow.

**C. Casimir and MEMS, 25 to 36:** 25. Gap 25 nm vs 10 nm inconsistency. 26. Stiction not modeled. 27. Pull-in instability ignored. 28. Roughness effect ignored. 29. Thermal drift at 4 K underestimated. 30. Fabrication yield for $10^6$ cavities unrealistic. 31. $10^{12}$ per m2 impossible. 32. Parallel failure mode ignored. 33. Metrology method missing. 34. Feedback bandwidth missing. 35. Vacuum lifetime missing. 36. Radiation damage ignored.

**D. Schumann and Waveguide, 37 to 48:** 37. $Z_{Sch}$ formula oversimplified. 38. Attenuation ignored. 39. Mode structure oversimplified. 40. Day-night asymmetry ignored. 41. Solar activity effect understated. 42. Lightning source interference ignored. 43. Receiver noise floor ignored. 44. Polarization ignored. 45. Ground conductivity variation ignored. 46. Borehole coupling efficiency missing. 47. PLL lock time optimistic. 48. Coherence time overstated.

**E. Architecture and Scaling, 49 to 60:** 49. Layer dependencies circular. 50. Bootstrap power insufficient. 51. Node count vs spacing error. 52. Geodesic lattice not defined. 53. Continental controller latency ignored. 54. Single point of failure in clock. 55. No redundancy model. 56. No graceful degradation. 57. Scaling law for QVEE missing. 58. 1 km2 QVEE land use ignored. 59. 10 TW target without load model. 60. No demand profile.

**F. Materials, 61 to 72:** 61. Gold coating thickness missing. 62. SiN stress missing. 63. PZT creep missing. 64. HTS quench protection missing. 65. Helium supply risk ignored. 66. Copper helix inductance missing. 67. Basalt mechanical spec missing. 68. Electrum cost and sourcing missing. 69. Corrosion in borehole ignored. 70. Radiation and aging ignored. 71. Supply chain for cryocoolers missing. 72. End-of-life recycling missing.

**G. Safety and Environment, 73 to 84:** 73. No shutdown procedure. 74. No interlock. 75. Helium asphyxiation risk missing. 76. High voltage exposure missing. 77. Lightning protection missing. 78. Seismic design incomplete. 79. Construction safety missing. 80. Land use assessment missing. 81. Quarrying impact missing. 82. E-waste plan missing. 83. Water use missing. 84. Climate impact of ELF at scale missing.

**H. Cyber, EMI, Regulatory, 85 to 96:** 85. GPS spoofing ignored. 86. PLL spoofing ignored. 87. Firmware signing missing. 88. Network segmentation missing. 89. Remote override risk ignored. 90. EMI to geophysics ignored. 91. EMI to aviation ignored. 92. EMI to wildlife ignored. 93. ITU compliance assumed. 94. National spectrum ignored. 95. Environmental review ignored. 96. Polar treaty ignored.

**I. Economics, IP, Social, 97 to 108:** 97. Cost per node incomplete. 98. Opex missing. 99. Decommissioning missing. 100. Cost per watt missing. 101. Financing model missing. 102. IP search missing. 103. Tesla prior art ignored. 104. Patent on nature risk. 105. Community consent missing. 106. Benefit sharing missing. 107. Cultural review missing. 108. Energy poverty claim unproven.

**J. Definitions, Logic, Evidence, 109 to 120:** 109. ZPE density inconsistent. 110. Acronyms undefined. 111. Hypothesis vs fact blurred. 112. Sources missing. 113. Entropy language confused. 114. Power vs energy confused. 115. Voltage vs power confused. 116. Coherence vs power confused. 117. Analogy treated as identity. 118. Giza analogy overextended. 119. No null hypothesis. 120. No replication plan.

**K. Testing and Falsification, 121 to 132:** 121. No null hollow. 122. No calorimetry. 123. No blind analysis. 124. No pre-registration. 125. Go criteria too lax. 126. No kill criteria. 127. No independent replication. 128. No error budget. 129. No uncertainty propagation. 130. No data sharing plan. 131. No negative result publication. 132. No long-term drift test.

**L. Hollow Mapping, 133 to 144:** 133. Hollow used as metaphor, not ledger. 134. Betti numbers not tracked. 135. Cup product not used for logic. 136. Fundamental group not used for loops. 137. Scar not distinguished from signal. 138. Debt not booked. 139. Forcing not used for extension. 140. Lethe not used for forgetting. 141. Anti-hollow not used for null. 142. Chaotic Betti stability not checked. 143. Island repayment not modeled. 144. Self-attachment mistaken for power.

### Appendix B: 96 Novel Enhancements, 8 Groups x 12

**E1. Hollow formalism, 1 to 12:** 1. Betti ledger per cavity. 2. Persistent homology for gap drift. 3. Cup product logic for sensor fusion. 4. $\pi_1$ loop check for piezo hysteresis. 5. Scar tracking between models. 6. Debt functional per node. 7. Island term in entropy budget. 8. Forcing poset for new physics claims. 9. Double-negation null test. 10. Chaotic Betti stability monitor. 11. Torsion check for calibration drift. 12. Adamek fixed point as design limit, not source.

**E2. Measurement, 13 to 24:** 13. Independent calorimetry. 14. Photon counting with dark count. 15. Gap interferometry. 16. Drive power metering. 17. Cryocooler power metering. 18. Blind analysis pipeline. 19. Pre-registered null. 20. Interleaved null hollow. 21. Long-term drift log. 22. Error budget table. 23. Open data. 24. Replication kit.

**E3. Cavity engineering, 25 to 36:** 25. Stiction-resistant coating. 26. Pull-in limiter. 27. Redundant cavity banks. 28. Hot-swap MEMS module. 29. Roughness metrology. 30. Stress-compensated SiN. 31. Low-hysteresis piezo. 32. Cryo-compatible adhesive. 33. Vacuum getter. 34. Radiation-hard electronics. 35. Self-test capacitance. 36. Failure isolation.

**E4. Telluric and Schumann sensing, 37 to 48:** 37. Metered source testbed. 38. Multi-distance receivers. 39. Magnetotelluric coordination. 40. Ionospheric sounding. 41. Seismic co-sensing. 42. Lightning discrimination. 43. Dual time references. 44. Holdover oscillator. 45. Authenticated time. 46. Low-power beacon. 47. Adaptive PLL. 48. Sagnac calibration.

**E5. Grid and storage, 49 to 60:** 49. Existing grid as power system. 50. Standard inverter interface. 51. Anti-islanding. 52. Metering and interconnection. 53. Renewable supply for nodes. 54. MHD for node electronics only. 55. Battery for sensing continuity. 56. Supercapacitor for PLL holdover. 57. Load model for sensing. 58. Demand profile excluded. 59. Outage plan is grid plan. 60. No power injection without approval.

**E6. Safety and governance, 61 to 72:** 61. Fail-closed interlock. 62. Local override. 63. Helium recovery. 64. High-voltage grounding. 65. Lightning protection. 66. Seismic base isolation. 67. Safety case per node. 68. Environmental review. 69. EMI limit. 70. Spectrum license. 71. Community consent. 72. Benefit sharing agreement.

**E7. Computation and control, 73 to 84:** 73. Signed firmware. 74. Segmented network. 75. No internet safety control. 76. Anomaly detection. 77. Betti drift alarm. 78. Debt ledger dashboard. 79. Digital twin with losses. 80. Validated numerics for Conley index. 81. Uncertainty propagation. 82. Versioned data. 83. Audit log. 84. Independent verification.

**E8. Programme and community, 85 to 96:** 85. Phased gates with kills. 86. Realistic timeline. 87. Costed sensing array. 88. Open null results. 89. Freedom-to-operate search. 90. Open fabrication notes. 91. Community sensor data. 92. Local jobs. 93. Cultural review of form. 94. Low-mast alternative. 95. Buried electrode alternative. 96. Sunset and decommissioning plan.

**Closing:** The Hollow does not give free power. It gives a stricter ledger: count the holes, pay the debt, test the null, keep the grid that already works.

<img width="2048" height="1152" alt="image" src="https://github.com/user-attachments/assets/380445c7-1bfb-4f1c-92e3-10064a18ad34" />

<img width="2048" height="1152" alt="image" src="https://github.com/user-attachments/assets/9e19407d-d230-4d63-b570-cb4937ce02ab" />

<img width="2048" height="1152" alt="image" src="https://github.com/user-attachments/assets/8bd553f7-abde-4646-b4ef-0906c5e02648" />
