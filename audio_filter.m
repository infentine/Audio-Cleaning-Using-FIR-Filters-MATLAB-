clc;
clear;
close all;

[file, path] = uigetfile('*.wav'); 
if isequal(file,0)
    error('No file selected');
end

[x, Fs] = audioread(fullfile(path, file));

x = x(:,1);                  
x = x / max(abs(x));      

N      = length(x);
t      = (0:N-1) / Fs;
NFFT   = 2^nextpow2(N);
f_axis = (0:NFFT/2) * Fs / NFFT;

h_notch = fir1(512, [47.5 52.5]/(Fs/2), 'stop');


h_hp = fir1(256, 80/(Fs/2), 'high');


h_lp = fir1(256, 8000/(Fs/2), 'low');


h_bp = fir1(256, [300 3400]/(Fs/2), 'bandpass');


y_notch = filter(h_notch, 1, x);
y_hp    = filter(h_hp,    1, x);
y_lp    = filter(h_lp,    1, x);
y_bp    = filter(h_bp,    1, x);


scale = 0.99;

y_notch = scale * y_notch / max(abs(y_notch));
y_hp    = scale * y_hp    / max(abs(y_hp));
y_lp    = scale * y_lp    / max(abs(y_lp));
y_bp    = scale * y_bp    / max(abs(y_bp));


audiowrite('filtered_notch.wav', y_notch, Fs);
audiowrite('filtered_hp.wav',    y_hp,    Fs);
audiowrite('filtered_lp.wav',    y_lp,    Fs);
audiowrite('filtered_bp.wav',    y_bp,    Fs);


X = abs(fft(x, NFFT));
X = X(1:NFFT/2+1);
X_db = 20*log10(X + 1e-10);


signals = {x, y_notch, y_hp, y_lp, y_bp};
names = {'Original','Notch (50 Hz)','High Pass (80 Hz)','Low Pass (8 kHz)','Band Pass (300–3400 Hz)'};

figure('Name','SNS Audio Filtering','Position',[50 50 1400 900]);

for k = 1:5
    sig = signals{k};

   
    Y = abs(fft(sig, NFFT));
    Y = Y(1:NFFT/2+1);
    Y_db = 20*log10(Y + 1e-10);

    
    subplot(5,2,2*k-1);
    plot(t, sig);
    xlim([0 min(2, t(end))]);
    title([names{k} ' — Time Domain']);
    xlabel('Time (s)');
    ylabel('Amplitude');
    grid on;

   
    subplot(5,2,2*k);
    plot(f_axis, Y_db);
    xlim([0 10000]);
    title([names{k} ' — Frequency Domain']);
    xlabel('Frequency (Hz)');
    ylabel('Magnitude (dB)');
    grid on;
end

sgtitle('Audio Cleaning Using FIR Filters (Convolution-Based)', 'FontSize', 14);


disp('Playing Original...');
sound(x, Fs);
pause(6);

disp('Playing Bandpass Filtered...');
sound(y_bp, Fs);

disp('==> DONE! Plots generated + audio files saved.');
