clc; clear; close all;

% =========================================================================
% --- System Parameters (Task 2: WiFi IEEE 802.11n) ---
% =========================================================================
Pt_dBm    = 0;                          % Transmitted power: 1 mW = 0 dBm
Pt_W      = 10^(Pt_dBm/10) * 1e-3;    % Convert to Watts
f         = 2.4e9;                      % Frequency: 2.4 GHz
c         = 3e8;                        % Speed of light
lambda    = c / f;                      % Wavelength
ht        = 50;                         % Transmitter height (m)
hr        = 2;                          % Receiver height (m)
L         = 1;                          % System losses (1 = no loss)
R         = -1;                         % Reflection coefficient (perfect ground)

% Antenna Gains
G_los_dBi = 3;                          % LOS gain = 3 dBi
G_ref_dBi = 0;                          % Reflected gain = 0 dBi
G_los     = 10^(G_los_dBi / 10);       % Convert to linear
G_ref     = 10^(G_ref_dBi / 10);       % Convert to linear

% Critical distance and distance array
dc = (4 * ht * hr) / lambda;
d  = logspace(-1, 5, 10000);           % 0.1 to 100,000 m

% =========================================================================
% --- Call External Functions ---
% =========================================================================
Pr_exact_dBm  = TwoRayModel_Exact (Pt_W, G_los, G_ref, R, lambda, ht, hr, d);
Pr_approx_dBm = TwoRayModel_Approx(Pt_W, G_los, G_ref, lambda, ht, hr, L, d);

% =========================================================================
% --- Plot: Received Power vs Distance ---
% =========================================================================
figure('Color', 'w');
semilogx(d, Pr_exact_dBm,  'b-', 'LineWidth', 1.5); hold on;
semilogx(d, Pr_approx_dBm, 'r-', 'LineWidth', 1.5);
xline(ht, 'k--', 'h_t', 'LabelVerticalAlignment', 'bottom', 'LineWidth', 1);
xline(dc, 'g--', 'd_c', 'LabelVerticalAlignment', 'bottom', 'LineWidth', 1);
grid on;
title('Two Ray Ground Reflection Propagation Model');
xlabel('Distance (m)');
ylabel('Received Power (dBm)');
legend('Exact Two-Ray Model', 'Approximation (Table 2.1)', ...
       'Location', 'SouthWest');
xlim([1e-1 1e5]);

% =========================================================================
% --- Print Summary ---
% =========================================================================
fprintf('\n=========================================\n');
fprintf('  Two-Ray Ground Reflection Model Summary \n');
fprintf('=========================================\n');
fprintf('Frequency        : %.1f GHz\n', f/1e9);
fprintf('Wavelength       : %.4f m\n',   lambda);
fprintf('Tx Height (ht)   : %.1f m\n',   ht);
fprintf('Rx Height (hr)   : %.1f m\n',   hr);
fprintf('Critical dist dc : %.2f m\n',   dc);
fprintf('G_los            : %.1f dBi\n', G_los_dBi);
fprintf('G_ref            : %.1f dBi\n', G_ref_dBi);
fprintf('Tx Power         : %.1f dBm (%.0f mW)\n', Pt_dBm, Pt_W*1e3);
fprintf('=========================================\n');