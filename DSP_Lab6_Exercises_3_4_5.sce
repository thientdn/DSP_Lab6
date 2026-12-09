// ============================================================================
// DSP Lab #6 - Exercises 3, 4, and 5
// One-run Scilab script: generates four PNG files (one combined magnitude/phase figure per signal or system)
// Frequency variable: omega in rad/sample, over [-pi, pi].
// ============================================================================

clear;
clc;

// Use the script's own folder so the output location does not depend on the
// current working directory from which Scilab was launched.
scriptDir = get_absolute_file_path("DSP_Lab6_Exercises_3_4_5.sce");
if scriptDir == "" then
    scriptDir = pwd() + filesep();
end
outDir = scriptDir + "DSP_Lab6_345_plots";
if ~isdir(outDir) then
    mkdir(outDir);
end

// Dense frequency grid for smooth spectra.
Nw = 2001;
omega = linspace(-%pi, %pi, Nw);

// Return the principal-value phase in radians. At spectral zeros, phase is
// undefined, so those samples are replaced by NaN to avoid misleading lines.
function phase = spectrum_phase(X)
    phase = atan(imag(X), real(X));
    zeroIdx = find(abs(X) < 1d-10);
    if size(zeroIdx, "*") > 0 then
        phase(zeroIdx) = %nan;
    end
endfunction

// Save the currently active graphics window as a PNG file.
function save_spectrum_plot(filename)
    xs2png(gcf(), filename);
endfunction

// ============================================================================
// EXERCISE 3
// x1[n] = (0.1)^n u[n]
// X1(e^jw) = 1 / (1 - 0.1 exp(-jw))
// ============================================================================
X31 = 1 ./ (1 - 0.1 .* exp(-%i .* omega));
A31 = abs(X31);
P31 = spectrum_phase(X31);

// One figure per signal: amplitude spectrum (absolute value) on top, phase below.
scf(1); clf();
subplot(2, 1, 1);
plot(omega, A31);
xgrid();
xtitle("Exercise 3(a): Amplitude Spectrum of x1[n]", "Angular frequency omega (rad/sample)", "|X1(e^{j omega})|");
subplot(2, 1, 2);
plot(omega, P31);
xgrid();
xtitle("Exercise 3(a): Phase Spectrum of x1[n]", "Angular frequency omega (rad/sample)", "Phase X1(e^{j omega}) (rad)");
save_spectrum_plot(outDir + filesep() + "Exercise3a_Spectra.png");

// x2[n] = delta[n] + delta[n-1] + delta[n-2] + delta[n-3]
// X2(e^jw) = 1 + exp(-jw) + exp(-j2w) + exp(-j3w)
X32 = 1 + exp(-%i .* omega) + exp(-%i .* 2 .* omega) + exp(-%i .* 3 .* omega);
A32 = abs(X32);
P32 = spectrum_phase(X32);

scf(2); clf();
subplot(2, 1, 1);
plot(omega, A32);
xgrid();
xtitle("Exercise 3(b): Amplitude Spectrum of x2[n]", "Angular frequency omega (rad/sample)", "|X2(e^{j omega})|");
subplot(2, 1, 2);
plot(omega, P32);
xgrid();
xtitle("Exercise 3(b): Phase Spectrum of x2[n]", "Angular frequency omega (rad/sample)", "Phase X2(e^{j omega}) (rad)");
save_spectrum_plot(outDir + filesep() + "Exercise3b_Spectra.png");

// ============================================================================
// EXERCISE 4
// y[n] + 0.1 y[n-1] + 0.2 y[n-2] = x[n]
// H(e^jw) = 1 / (1 + 0.1 exp(-jw) + 0.2 exp(-j2w))
// ============================================================================
H4 = 1 ./ (1 + 0.1 .* exp(-%i .* omega) + 0.2 .* exp(-%i .* 2 .* omega));
A4 = abs(H4);
P4 = spectrum_phase(H4);

scf(3); clf();
subplot(2, 1, 1);
plot(omega, A4);
xgrid();
xtitle("Exercise 4: Amplitude Spectrum of H(e^{j omega})", "Angular frequency omega (rad/sample)", "|H(e^{j omega})|");
subplot(2, 1, 2);
plot(omega, P4);
xgrid();
xtitle("Exercise 4: Phase Spectrum of H(e^{j omega})", "Angular frequency omega (rad/sample)", "Phase H(e^{j omega}) (rad)");
save_spectrum_plot(outDir + filesep() + "Exercise4_Spectra.png");

// ============================================================================
// EXERCISE 5
// h[n] = delta[n] + delta[n-1]
// x[n] = (0.5)^n u[n]
// H(e^jw) = 1 + exp(-jw)
// X(e^jw) = 1 / (1 - 0.5 exp(-jw))
// Y(e^jw) = H(e^jw) X(e^jw)
// y[n] = (0.5)^n u[n] + (0.5)^(n-1) u[n-1]
// ============================================================================
H5 = 1 + exp(-%i .* omega);
X5 = 1 ./ (1 - 0.5 .* exp(-%i .* omega));
Y5 = H5 .* X5;
A5 = abs(Y5);
P5 = spectrum_phase(Y5);

scf(4); clf();
subplot(2, 1, 1);
plot(omega, A5);
xgrid();
xtitle("Exercise 5: Amplitude Spectrum of Output Y(e^{j omega})", "Angular frequency omega (rad/sample)", "|Y(e^{j omega})|");
subplot(2, 1, 2);
plot(omega, P5);
xgrid();
xtitle("Exercise 5: Phase Spectrum of Output Y(e^{j omega})", "Angular frequency omega (rad/sample)", "Phase Y(e^{j omega}) (rad)");
save_spectrum_plot(outDir + filesep() + "Exercise5_Spectra.png");

mprintf("\nDSP Lab 6 - Exercises 3, 4, and 5 completed.\n");
mprintf("Four Scilab graphics windows were generated; four PNG files were saved in:\n%s\n", outDir);
mprintf("Note: phase is shown in its principal range [-pi, pi]. At spectral zeros, phase is undefined.\n");
