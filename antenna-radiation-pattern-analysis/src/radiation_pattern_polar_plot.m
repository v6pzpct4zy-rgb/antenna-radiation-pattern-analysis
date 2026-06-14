%% --- CODE 1: POLAR RADIATION PATTERN PLOT ---
clc; clear; close all;

% ========================================================
% 1. SETTINGS: ENTER FILENAME HERE
% ========================================================
% Ensure the CSV file is in your MATLAB Current Folder
filename = 'dipole_H.csv'; % <--- UPDATE THIS NAME

% ========================================================
% 2. DATA READING AND PROCESSING
% ========================================================
if ~isfile(filename)
    error('ERROR: File "%s" not found. Please check the filename.', filename);
end

% Read CSV file (ignores lines starting with '!')
data = readmatrix(filename, 'CommentStyle', '!');

% Extract Columns
angles_deg = data(:, 1); % Column 1: Angle (Degrees)
power_db   = data(:, 2); % Column 2: Power (dB)

% Normalization (Shift maximum value to 0 dB)
power_norm = power_db - max(power_db);

% Convert Degrees to Radians (Required for polarplot function)
angles_rad = deg2rad(angles_deg);

% ========================================================
% 3. PLOTTING
% ========================================================
figure('Name', 'Polar Radiation Pattern', 'Color', 'w');

% Create Polar Plot
p = polarplot(angles_rad, power_norm, 'b', 'LineWidth', 2);

% --- AXIS CONFIGURATION ---
ax = gca;
ax.ThetaZeroLocation = 'right';       % Set 0 Degrees to East (Right)
ax.ThetaDir = 'counterclockwise';     % Counter-Clockwise (90 Degrees at Top)

% --- VISUAL SETTINGS ---
rlim([-40 0]);  % Range: Center -40 dB, Outer Ring 0 dB
title({['Polar Radiation Pattern']; ['File: ' filename]}, 'Interpreter', 'none');
legend('Measured Pattern', 'Location', 'best');
grid on;

fprintf('Success: Polar plot generated for %s\n', filename);