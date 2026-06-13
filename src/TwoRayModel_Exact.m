function Pr_dBm = TwoRayModel_Exact(Pt_W, G_los, G_ref, R, lambda, ht, hr, d)
% =========================================================================
% TwoRayModel_Exact: Computes received power using the exact two-ray
% ground reflection model.
%
% Inputs:
%   Pt_W    - Transmitted power in Watts
%   G_los   - LOS antenna gain (linear)
%   G_ref   - Reflected path antenna gain (linear)
%   R       - Ground reflection coefficient
%   lambda  - Wavelength (m)
%   ht      - Transmitter antenna height (m)
%   hr      - Receiver antenna height (m)
%   d       - Distance array (m)
%
% Output:
%   Pr_dBm  - Received power array in dBm
% =========================================================================

    % LOS and reflected path distances
    d_los = sqrt(d.^2 + (ht - hr)^2);
    d_ref = sqrt(d.^2 + (ht + hr)^2);

    % Phase difference between LOS and reflected ray
    phi = (2 * pi * (d_ref - d_los)) / lambda;

    % Exact received power (Watts)
    Pr_W = Pt_W * (lambda / (4*pi))^2 * ...
           abs( sqrt(G_los) ./ d_los  +  R * sqrt(G_ref) .* exp(-1j * phi) ./ d_ref ).^2;

    % Convert to dBm
    Pr_dBm = 10 * log10(Pr_W / 1e-3);
end