% Standalone portfolio demo: frequency sampling vs observation duration.
clear; close all;
fs = 120e3;
durations = [2 4 8]*1e-3;
nfft = 4096;
f = (0:nfft/2)*fs/nfft;
figure('Name','Frequency resolvability');
for k = 1:numel(durations)
    t = (0:round(fs*durations(k))-1)/fs;
    x = cos(2*pi*6000*t) + cos(2*pi*5500*t);
    X = abs(fft(x,nfft))/numel(t);
    subplot(1,3,k);
    plot(f/1000, X(1:nfft/2+1)); xlim([4 7.5]); grid on;
    xlabel('Frequency (kHz)'); ylabel('Normalized magnitude');
    title(sprintf('%.0f ms record',durations(k)*1e3));
end
