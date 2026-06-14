## Radiation Pattern and Antenna Gain Analysis

This section includes measured radiation pattern analysis for dipole and Yagi-Uda antennas. The E-plane and H-plane radiation patterns were plotted using MATLAB in both polar and rectangular formats. The measurements were used to compare the directional behavior of the antennas and to evaluate gain and directivity using Friis transmission-based calculations.

The Yagi-Uda antenna showed higher directivity than the dipole antenna, confirming its beam-focusing behavior. The dipole antenna showed broader and more stable radiation characteristics, while the Yagi-Uda antenna provided stronger directional performance near its design frequency.

### Additional Scripts

* `radiation_pattern_polar_plot.m`: generates normalized polar radiation pattern plots from measured antenna data.
* `radiation_pattern_rectangular_plot.m`: generates rectangular radiation pattern plots with -3 dB and -10 dB reference levels.
* `s11_dipole_yagi_comparison.py`: compares measured S11 reflection coefficient data for dipole and Yagi-Uda antennas.
