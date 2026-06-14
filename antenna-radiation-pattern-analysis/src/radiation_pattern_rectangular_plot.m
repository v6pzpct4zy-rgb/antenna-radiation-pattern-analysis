
%% --- CODE 2: RECTANGULAR RADIATION PATTERN PLOT ---
clc; clear; close all;

% ========================================================
% 1. SETTINGS: ENTER FILENAME HERE
% ========================================================
filename = 'dipole_E.csv'; % <--- UPDATE THIS NAME

% ========================================================
% 2. DATA READING AND PROCESSING
% ========================================================
if ~isfile(filename)
    error('ERROR: File "%s" not found. Please check the filename.', filename);
end

% Read Data
data = readmatrix(filename, 'CommentStyle', '!');

angles_deg = data(:, 1);
power_db   = data(:, 2);

% Normalization
power_norm = power_db - max(power_db);

% ========================================================
% 3. PLOTTING
% ========================================================
figure('Name', 'Rectangular Radiation Pattern', 'Color', 'w');

% Plot Main Data
plot(angles_deg, power_norm, 'b', 'LineWidth', 2, 'DisplayName', 'Measured Pattern');
hold on;

% --- REFERENCE LINES ---
% Add a red dashed line at -3 dB (Half Power Beamwidth Level)
yline(-3, 'r--', 'LineWidth', 1.5, 'DisplayName', '-3 dB Level (HPBW)');
% Add a green dotted line at -10 dB (Side Lobe Level Reference)
yline(-10, 'g:', 'LineWidth', 1.5, 'DisplayName', '-10 dB Level');
hold off;

% --- AXIS CONFIGURATION ---
xlabel('Angle (Degrees)', 'FontSize', 12);
ylabel('Normalized Power (dB)', 'FontSize', 12);
title({['Rectangular Radiation Pattern']; ['File: ' filename]}, 'Interpreter', 'none');

% Limits
xlim([min(angles_deg) max(angles_deg)]); % Fit X-axis to data range
ylim([-40 2]);                           % Y-axis range

% Set X-ticks every 30 degrees for better readability
xticks(min(angles_deg):30:max(angles_deg));

grid on;
grid minor; % Add minor grid lines
legend('show', 'Location', 'southeast');

fprintf('Success: Rectangular plot generated for %s\n', filename);
