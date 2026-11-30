%% Statistical Analysis of IRS-Assisted Wireless Network
% Rayleigh fading channel
% Statistical parameters:
% Mean, Standard Deviation, Variance, PDF and CDF
%
% Four stages:
% (a) Signal transmitted by Transmitter
% (b) Signal received at IRS
% (c) Signal transmitted/reflected by IRS
% (d) Signal received at Receiver

clc;
clear;
close all;

%% 1. SYSTEM PARAMETERS
Nsym = 1e5;                     % Number of transmitted symbols
Nirs = 32;                      % Number of IRS reflecting elements
SNR_dB = 20;                    % SNR in dB
Pt = 1;                         % Transmitted signal power

% Noise power
SNR = 10^(SNR_dB/10);
NoisePower = Pt / SNR;

%% 2. GENERATE TRANSMITTED SIGNAL
% QPSK transmitted signal
bits = randi([0 1], 2*Nsym, 1);

% QPSK mapping
b1 = bits(1:2:end);
b2 = bits(2:2:end);
xT = ((2*b1 - 1) + 1j*(2*b2 - 1)) / sqrt(2);

% Normalize signal power
xT = xT / sqrt(mean(abs(xT).^2));

%% 3. RAYLEIGH CHANNEL: TRANSMITTER --> IRS
% Channel matrix:
% Rows = IRS elements
% Columns = transmitted symbols
h_TI = (randn(Nirs, Nsym) + 1j*randn(Nirs, Nsym)) / sqrt(2);

%% 4. SIGNAL RECEIVED AT EACH IRS ELEMENT
% Received signal at IRS elements
xIRS_element = h_TI .* repmat(xT.', Nirs, 1);

% Combine signals arriving at IRS
% Here we calculate the average received envelope
xIRS = sum(xIRS_element, 1) / sqrt(Nirs);

%% 5. IRS PHASE OPTIMIZATION
% Phase of each Tx-IRS channel
phase_TI = angle(h_TI);

% IRS phase compensation
theta_IRS = -phase_TI;

% Reflection coefficient
beta = ones(Nirs, Nsym);

% IRS reflection coefficient
Gamma_IRS = beta .* exp(1j * theta_IRS);

%% 6. SIGNAL TRANSMITTED/REFLECTED BY IRS
% Apply IRS phase shifts
xIRS_reflected_elements = Gamma_IRS .* xIRS_element;

% Coherent combination of IRS reflected signals
xIRS_TX = sum(xIRS_reflected_elements, 1) / sqrt(Nirs);

%% 7. RAYLEIGH CHANNEL: IRS --> RECEIVER
% IRS-to-Receiver Rayleigh fading
h_IR = (randn(Nirs, Nsym) + 1j*randn(Nirs, Nsym)) / sqrt(2);

%% 8. SIGNAL PROPAGATION FROM IRS TO RECEIVER
% Signal from every IRS element to receiver
y_IR_elements = h_IR .* xIRS_reflected_elements;

% Combine all IRS paths
y_R_noiseless = sum(y_IR_elements, 1) / sqrt(Nirs);

%% 9. ADD AWGN NOISE
noise = sqrt(NoisePower/2) * (randn(1, Nsym) + 1j*randn(1, Nsym));
yR = y_R_noiseless + noise;

%% 10. SIGNAL AMPLITUDE AT FOUR STAGES
% (a) Transmitter signal amplitude
A_TX = abs(xT);

% (b) Signal received at IRS
A_IRS = abs(xIRS);

% (c) Signal transmitted/reflected from IRS
A_IRS_TX = abs(xIRS_TX);

% (d) Signal received at Receiver
A_RX = abs(yR);

%% 11. CALCULATE STATISTICAL PARAMETERS
Mean_TX = mean(A_TX);
Std_TX  = std(A_TX);
Var_TX  = var(A_TX);

Mean_IRS = mean(A_IRS);
Std_IRS  = std(A_IRS);
Var_IRS  = var(A_IRS);

Mean_IRS_TX = mean(A_IRS_TX);
Std_IRS_TX  = std(A_IRS_TX);
Var_IRS_TX  = var(A_IRS_TX);

Mean_RX = mean(A_RX);
Std_RX  = std(A_RX);
Var_RX  = var(A_RX);

%% 12. DISPLAY STATISTICAL PARAMETERS
fprintf('\n');
fprintf('=============================================\n');
fprintf(' STATISTICAL ANALYSIS OF IRS WIRELESS NETWORK\n');
fprintf(' Rayleigh Fading Channel\n');
fprintf('=============================================\n');

fprintf('\n(a) TRANSMITTER SIGNAL\n');
fprintf('Mean               = %.6f\n', Mean_TX);
fprintf('Standard Deviation = %.6f\n', Std_TX);
fprintf('Variance           = %.6f\n', Var_TX);

fprintf('\n(b) SIGNAL RECEIVED AT IRS\n');
fprintf('Mean               = %.6f\n', Mean_IRS);
fprintf('Standard Deviation = %.6f\n', Std_IRS);
fprintf('Variance           = %.6f\n', Var_IRS);

fprintf('\n(c) SIGNAL TRANSMITTED/REFLECTED BY IRS\n');
fprintf('Mean               = %.6f\n', Mean_IRS_TX);
fprintf('Standard Deviation = %.6f\n', Std_IRS_TX);
fprintf('Variance           = %.6f\n', Var_IRS_TX);

fprintf('\n(d) SIGNAL RECEIVED AT RECEIVER\n');
fprintf('Mean               = %.6f\n', Mean_RX);
fprintf('Standard Deviation = %.6f\n', Std_RX);
fprintf('Variance           = %.6f\n', Var_RX);

%% 13. STATISTICAL PARAMETER TABLE
Stage = {
    'Transmitter'
    'Received at IRS'
    'Reflected by IRS'
    'Received at Receiver'
};

MeanValue = [
    Mean_TX
    Mean_IRS
    Mean_IRS_TX
    Mean_RX
];

StdValue = [
    Std_TX
    Std_IRS
    Std_IRS_TX
    Std_RX
];

VarianceValue = [
    Var_TX
    Var_IRS
    Var_IRS_TX
    Var_RX
];

Results = table(Stage, MeanValue, StdValue, VarianceValue);
disp(' ');
disp('STATISTICAL PARAMETER TABLE');
disp(Results);

%% 14. PDF AND CDF USING HISTOGRAM
figure;
subplot(2,2,1);
histogram(A_TX, 100, 'Normalization', 'pdf');
grid on;
xlabel('Amplitude');
ylabel('PDF');
title('(a) Transmitted Signal - PDF');

subplot(2,2,2);
histogram(A_IRS, 100, 'Normalization', 'pdf');
grid on;
xlabel('Amplitude');
ylabel('PDF');
title('(b) Signal Received at IRS - PDF');

subplot(2,2,3);
histogram(A_IRS_TX, 100, 'Normalization', 'pdf');
grid on;
xlabel('Amplitude');
ylabel('PDF');
title('(c) IRS Reflected Signal - PDF');

subplot(2,2,4);
histogram(A_RX, 100, 'Normalization', 'pdf');
grid on;
xlabel('Amplitude');
ylabel('PDF');
title('(d) Received Signal - PDF');

%% 15. CDF PLOTS
figure;
[f1, x1] = ecdf(A_TX);
[f2, x2] = ecdf(A_IRS);
[f3, x3] = ecdf(A_IRS_TX);
[f4, x4] = ecdf(A_RX);

subplot(2,2,1);
plot(x1, f1, 'LineWidth', 1.5);
grid on;
xlabel('Amplitude');
ylabel('CDF');
title('(a) Transmitted Signal - CDF');

subplot(2,2,2);
plot(x2, f2, 'LineWidth', 1.5);
grid on;
xlabel('Amplitude');
ylabel('CDF');
title('(b) Signal Received at IRS - CDF');

subplot(2,2,3);
plot(x3, f3, 'LineWidth', 1.5);
grid on;
xlabel('Amplitude');
ylabel('CDF');
title('(c) IRS Reflected Signal - CDF');

subplot(2,2,4);
plot(x4, f4, 'LineWidth', 1.5);
grid on;
xlabel('Amplitude');
ylabel('CDF');
title('(d) Received Signal - CDF');

%% 16. COMBINED PDF COMPARISON
figure;
histogram(A_TX, 100, 'Normalization', 'pdf');
hold on;
histogram(A_IRS, 100, 'Normalization', 'pdf');
histogram(A_IRS_TX, 100, 'Normalization', 'pdf');
histogram(A_RX, 100, 'Normalization', 'pdf');
grid on;
xlabel('Signal Amplitude');
ylabel('Probability Density');
title('PDF Comparison of Four Signal Propagation Stages');
legend('Transmitter', ...
       'Received at IRS', ...
       'Reflected by IRS', ...
       'Received at Receiver');

%% 17. COMBINED CDF COMPARISON
figure;
plot(x1, f1, 'LineWidth', 1.5);
hold on;
plot(x2, f2, 'LineWidth', 1.5);
plot(x3, f3, 'LineWidth', 1.5);
plot(x4, f4, 'LineWidth', 1.5);
grid on;
xlabel('Signal Amplitude');
ylabel('Cumulative Probability');
title('CDF Comparison of Four Signal Propagation Stages');
legend('Transmitter', ...
       'Received at IRS', ...
       'Reflected by IRS', ...
       'Received at Receiver');

%% 18. MEAN COMPARISON
MeanValues = [Mean_TX Mean_IRS Mean_IRS_TX Mean_RX];
figure;
bar(MeanValues);
grid on;
set(gca, 'XTickLabel', ...
    {'Transmitter', 'IRS RX', 'IRS Reflected', 'Receiver RX'});
ylabel('Mean Amplitude');
title('Mean Signal Amplitude');

%% 19. STANDARD DEVIATION COMPARISON
StdValues = [Std_TX Std_IRS Std_IRS_TX Std_RX];
figure;
bar(StdValues);
grid on;
set(gca, 'XTickLabel', ...
    {'Transmitter', 'IRS RX', 'IRS Reflected', 'Receiver RX'});
ylabel('Standard Deviation');
title('Standard Deviation of Signal Amplitude');

%% 20. VARIANCE COMPARISON
VarValues = [Var_TX Var_IRS Var_IRS_TX Var_RX];
figure;
bar(VarValues);
grid on;
set(gca, 'XTickLabel', ...
    {'Transmitter', 'IRS RX', 'IRS Reflected', 'Receiver RX'});
ylabel('Variance');
title('Variance of Signal Amplitude');

%% END OF PROGRAM
fprintf('\nSimulation completed successfully.\n');
