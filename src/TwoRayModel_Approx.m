function Pr_dBm = TwoRayModel_Approx(Pt_W, G_los, G_ref, lambda, ht, hr, L, d)
% =========================================================================
% TwoRayModel_Approx: Computes received power using the piecewise
% approximation of the two-ray ground reflection model (Table 2.1).
%
% Inputs:
%   Pt_W    - Transmitted power in Watts
%   G_los   - LOS antenna gain (linear)
%   G_ref   - Reflected path antenna gain (linear)
%   lambda  - Wavelength (m)
%   ht      - Transmitter antenna height (m)
%   hr      - Receiver antenna height (m)
%   L       - System losses factor
%   d       - Distance array (m)
%
% Output:
%   Pr_dBm  - Received power array in dBm
% =========================================================================

    % Critical distance
    dc = (4 * ht * hr) / lambda;

    % Constant factors for each region
    K_near = G_los * G_ref * (lambda^2) / ((4*pi)^2 * L);   % Region 1 & 2
    K_far  = G_los * G_ref * (ht^2 * hr^2) / L;             % Region 3

    Pr_W = zeros(size(d));

    for i = 1:length(d)
        if d(i) < ht
            % Region 1: d < ht — almost flat, ~1/(d^2 + ht^2)
            Pr_W(i) = Pt_W * K_near / (d(i)^2 + ht^2);

        elseif d(i) <= dc
            % Region 2: ht <= d <= dc — 20 dB/decade, ~1/d^2
            Pr_W(i) = Pt_W * K_near / d(i)^2;

        else
            % Region 3: d > dc — 40 dB/decade, ~1/d^4
            Pr_W(i) = Pt_W * K_far / d(i)^4;
        end
    end

    % Convert to dBm
    Pr_dBm = 10 * log10(Pr_W / 1e-3);
end