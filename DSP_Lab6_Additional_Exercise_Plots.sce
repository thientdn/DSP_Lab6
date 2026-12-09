// ============================================================================
// DSP Lab #6 - Additional Exercises plotting script
// Generates the plots explicitly required by Exercises 4.1, 4.2, 4.3,
// 4.4, 4.5, 4.9(a), 4.9(f), 4.9(g), and 4.11.
//
// Note:
// - A = 1, a = 1, and tau = 1 are illustrative normalized values for plots
//   whose parameters are symbolic in the textbook.
// - The frequency-domain impulses of periodic signals are displayed as
//   vertical lines whose heights represent impulse weights, not finite
//   Dirac-delta amplitudes.
// ============================================================================

clear;
clc;

Nw = 2001;

// ============================================================================
// Exercise 4.1(c): Power spectral density of a full-wave rectified sinusoid
// xa(t) = A*abs(sin(pi*t/tau))
// Sxa(F) = sum_k |ck|^2 delta(F-k/tau)
// ============================================================================

A41 = 1;
tau41 = 1;
K41 = 10;
k41 = -K41:K41;
F41 = k41 ./ tau41;
PSD41 = zeros(1, length(k41));

for q = 1:length(k41)
    if k41(q) == 0 then
        PSD41(q) = 4 * A41^2 / %pi^2;
    else
        PSD41(q) = 4 * A41^2 / (%pi^2 * (4*k41(q)^2 - 1)^2);
    end
end

scf(41); clf();
plot2d3(F41, PSD41);
xgrid();
xtitle("Exercise 4.1(c): Power Spectral Density", ...
       "Frequency F (Hz)", "Impulse weight |c_k|^2");
xs2png(41, "Exercise4_1_PSD.png");

// ============================================================================
// Exercise 4.2: Magnitude and phase spectra
// Illustrative parameters: A = 1, a = 1.
// (a) xa(t) = A*exp(-a*t)*u(t)
// (b) xa(t) = A*exp(-a*abs(t))
// ============================================================================

A42 = 1;
a42 = 1;
Fmax42 = 5 * a42 / (2 * %pi);
F42 = linspace(-Fmax42, Fmax42, Nw);

// Part (a)
X42a = A42 ./ (a42 + %i * 2 * %pi .* F42);
Mag42a = abs(X42a);
Phase42a = atan(imag(X42a), real(X42a));

scf(42); clf();
subplot(2,1,1);
plot(F42, Mag42a);
xgrid();
xtitle("Exercise 4.2(a): Magnitude Spectrum", ...
       "Frequency F (Hz)", "|X_a(F)|");
subplot(2,1,2);
plot(F42, Phase42a);
xgrid();
xtitle("Exercise 4.2(a): Phase Spectrum", ...
       "Frequency F (Hz)", "Phase (rad)");
xs2png(42, "Exercise4_2a_Spectra.png");

// Part (b)
X42b = 2 * A42 * a42 ./ (a42^2 + (2 * %pi .* F42).^2);
Mag42b = abs(X42b);
Phase42b = zeros(1, length(F42));

scf(43); clf();
subplot(2,1,1);
plot(F42, Mag42b);
xgrid();
xtitle("Exercise 4.2(b): Magnitude Spectrum", ...
       "Frequency F (Hz)", "|X_a(F)|");
subplot(2,1,2);
plot(F42, Phase42b);
xgrid();
xtitle("Exercise 4.2(b): Phase Spectrum", ...
       "Frequency F (Hz)", "Phase (rad)");
xs2png(43, "Exercise4_2b_Spectra.png");

// ============================================================================
// Exercise 4.3(a): Magnitude and phase spectra of the triangular pulse
// xa(t) = 1 - |t|/tau, |t| <= tau
// Xa(F) = tau * sinc^2(F*tau), normalized sinc(u)=sin(pi*u)/(pi*u)
// ============================================================================

tau43 = 1;
Fmax43 = 4 / tau43;
F43 = linspace(-Fmax43, Fmax43, Nw);
u43 = F43 .* tau43;
sinc43 = zeros(1, length(F43));

idx43 = find(abs(u43) > 1d-12);
idx043 = find(abs(u43) <= 1d-12);
sinc43(idx43) = sin(%pi .* u43(idx43)) ./ (%pi .* u43(idx43));
sinc43(idx043) = 1;

X43 = tau43 .* sinc43.^2;
Mag43 = abs(X43);
Phase43 = zeros(1, length(F43));
zero43 = find(abs(X43) < 1d-10);
if size(zero43, "*") > 0 then
    Phase43(zero43) = %nan;
end

scf(44); clf();
subplot(2,1,1);
plot(F43, Mag43);
xgrid();
xtitle("Exercise 4.3(a): Magnitude Spectrum", ...
       "Frequency F (Hz)", "|X_a(F)|");
subplot(2,1,2);
plot(F43, Phase43);
xgrid();
xtitle("Exercise 4.3(a): Phase Spectrum", ...
       "Frequency F (Hz)", "Phase (rad)");
xs2png(44, "Exercise4_3_Spectra.png");





// ============================================================================
// Exercise 4.4(a): Fourier-series magnitude and phase spectra
// Display the principal interval [-pi, pi]
// ============================================================================

N44 = 6;

// Frequency locations in ascending order
// k = 3, 4, 5, 0, 1, 2 respectively
omega44 = [-%pi, -2*%pi/3, -%pi/3, ...
             0, %pi/3, 2*%pi/3];

// Correctly reordered Fourier coefficients
c44 = [1/6, 0, 2/3, 3/2, 2/3, 0];

Mag44 = abs(c44);

// Phase is undefined for zero coefficients
Phase44 = [0, %nan, 0, 0, 0, %nan];

valid44 = [1, 3, 4, 5];

// Exact frequency-axis tick locations
tickPos44 = [-%pi, -2*%pi/3, -%pi/3, ...
              0, %pi/3, 2*%pi/3, %pi];

tickLab44 = ["-pi", "-2pi/3", "-pi/3", ...
             "0", "pi/3", "2pi/3", "pi"];

// ============================================================================
// Plot magnitude and phase spectra
// ============================================================================

scf(46);
clf();

// Magnitude spectrum
subplot(2,1,1);

plot2d3(omega44, Mag44);

ax = gca();
ax.data_bounds = [-%pi, 0; %pi, 1.7];

ax.x_ticks = tlist(["ticks", "locations", "labels"], ...
                   tickPos44', tickLab44');

xgrid();

xtitle("Exercise 4.4(a): Magnitude Spectrum", ...
       "Frequency omega_k (rad/sample)", "|c_k|");

// Phase spectrum
subplot(2,1,2);

plot2d(omega44(valid44), Phase44(valid44), style=-9);

ax = gca();
ax.data_bounds = [-%pi, -0.5; %pi, 0.5];

ax.x_ticks = tlist(["ticks", "locations", "labels"], ...
                   tickPos44', tickLab44');

xgrid();

xtitle("Exercise 4.4(a): Phase Spectrum", ...
       "Frequency omega_k (rad/sample)", "Phase (rad)");

xs2png(46, "Exercise4_4_Spectra.png");





// ============================================================================
// Exercise 4.5(a): PSD of the periodic discrete-time signal
// Fundamental frequency: omega0 = pi/4
// Display the principal interval [-pi, pi]
// ============================================================================

// Frequency locations
omega45 = [-%pi, -3*%pi/4, -%pi/2, -%pi/4, ...
             0, %pi/4, %pi/2, 3*%pi/4, %pi];

// Corresponding PSD impulse weights: 2*pi*|c_k|^2
PSDweights45 = 2*%pi .* ...
    [0, 1/16, 1/4, 1, 4, 1, 1/4, 1/16, 0];

// Exact frequency-axis ticks
tickPos45 = [-%pi, -3*%pi/4, -%pi/2, -%pi/4, ...
               0, %pi/4, %pi/2, 3*%pi/4, %pi];

tickLab45 = ["-pi", "-3pi/4", "-pi/2", "-pi/4", ...
             "0", "pi/4", "pi/2", "3pi/4", "pi"];

// ============================================================================
// Plot PSD
// ============================================================================

scf(47);
clf();

plot2d3(omega45, PSDweights45);

ax = gca();
ax.data_bounds = [-%pi, 0; %pi, 28];

ax.x_ticks = tlist(["ticks", "locations", "labels"], ...
                   tickPos45', tickLab45');

xgrid();

xtitle("Exercise 4.5(a): Power Spectral Density", ...
       "Angular frequency omega (rad/sample)", ...
       "Impulse weight 2*pi*|c_k|^2");

xs2png(47, "Exercise4_5_PSD.png");


// ============================================================================
// Exercise 4.9: DTFT magnitude and phase plots for parts (a), (f), and (g)
// ============================================================================

omega49 = linspace(-%pi, %pi, Nw);

// Part (a): x[n] = u[n] - u[n-6], n=0,...,5
X49a = zeros(1, Nw);
for q = 0:5
    X49a = X49a + exp(-%i .* q .* omega49);
end
Mag49a = abs(X49a);
Phase49a = atan(imag(X49a), real(X49a));
zero49a = find(abs(X49a) < 1d-10);
if size(zero49a, "*") > 0 then
    Phase49a(zero49a) = %nan;
end

scf(48); clf();
subplot(2,1,1);
plot(omega49, Mag49a);
xgrid();
xtitle("Exercise 4.9(a): Magnitude Spectrum", ...
       "Angular frequency omega (rad/sample)", "|X(omega)|");
subplot(2,1,2);
plot(omega49, Phase49a);
xgrid();
xtitle("Exercise 4.9(a): Phase Spectrum", ...
       "Angular frequency omega (rad/sample)", "Phase (rad)");
xs2png(48, "Exercise4_9a_Spectra.png");

// Part (f): x[n] = 2 - n/2, |n| <= 4; zero otherwise
n49f = -4:4;
x49f = 2 - n49f ./ 2;
X49f = zeros(1, Nw);
for q = 1:length(n49f)
    X49f = X49f + x49f(q) .* exp(-%i .* n49f(q) .* omega49);
end
Mag49f = abs(X49f);
Phase49f = atan(imag(X49f), real(X49f));
zero49f = find(abs(X49f) < 1d-10);
if size(zero49f, "*") > 0 then
    Phase49f(zero49f) = %nan;
end

scf(49); clf();
subplot(2,1,1);
plot(omega49, Mag49f);
xgrid();
xtitle("Exercise 4.9(f): Magnitude Spectrum", ...
       "Angular frequency omega (rad/sample)", "|X(omega)|");
subplot(2,1,2);
plot(omega49, Phase49f);
xgrid();
xtitle("Exercise 4.9(f): Phase Spectrum", ...
       "Angular frequency omega (rad/sample)", "Phase (rad)");
xs2png(49, "Exercise4_9f_Spectra.png");

// Part (g): x[n] = {-2, -1, 0, 1, 2}, with n=0 at the zero sample
X49g = -%i .* (4 .* sin(2 .* omega49) + 2 .* sin(omega49));
Mag49g = abs(X49g);
Phase49g = atan(imag(X49g), real(X49g));
zero49g = find(abs(X49g) < 1d-10);
if size(zero49g, "*") > 0 then
    Phase49g(zero49g) = %nan;
end

scf(50); clf();
subplot(2,1,1);
plot(omega49, Mag49g);
xgrid();
xtitle("Exercise 4.9(g): Magnitude Spectrum", ...
       "Angular frequency omega (rad/sample)", "|X(omega)|");
subplot(2,1,2);
plot(omega49, Phase49g);
xgrid();
xtitle("Exercise 4.9(g): Phase Spectrum", ...
       "Angular frequency omega (rad/sample)", "Phase (rad)");
xs2png(50, "Exercise4_9g_Spectra.png");

// ============================================================================
// Exercise 4.11: Sketch the complex sequence y[n]
// n=0 is at the sample with value 2 in x[n]={1,0,-1,2,3}.
// y[n] = x_e[n+2] - j*x_o[n]
// Plot real and imaginary parts separately.
// ============================================================================

n411 = -5:3;
y411 = [0.5, 0, 1 - 0.5*%i, 2, 1 + 2*%i, ...
        0, 0.5 - 2*%i, 0, 0.5*%i];

scf(51); clf();
subplot(2,1,1);
plot2d3(n411, real(y411));
xgrid();
xtitle("Exercise 4.11: Real Part of y[n]", ...
       "Discrete-time index n", "Re{y[n]}");
subplot(2,1,2);
plot2d3(n411, imag(y411));
xgrid();
xtitle("Exercise 4.11: Imaginary Part of y[n]", ...
       "Discrete-time index n", "Im{y[n]}");
xs2png(51, "Exercise4_11_Sequence.png");

// ============================================================================
// End of script
// ============================================================================

mprintf("Additional Exercise plots have been generated.\n");
