% Synthetic complex scattering field and amplitude/intensity statistics.
clear; close all; rng(2);
n=256; [x,y]=meshgrid(-6:6);
h=exp(-(x.^2+y.^2)/(2*1.5^2)); h=h/sqrt(sum(h(:).^2));
a=conv2(randn(n)+1i*randn(n),h,'same');
[X,Y]=meshgrid(1:n);
mask=(X-n/2).^2+(Y-n/2).^2 < 36^2;
a(mask)=a(mask)*10^(-6/20);
env=abs(a); db=20*log10(max(env/max(env(:)),eps));
roi=(X>15 & X<n-15 & Y>15 & Y<n-15 & ~mask);
samples=env(roi); intensity=samples.^2;
figure('Name','Synthetic speckle');
subplot(1,3,1); imagesc(db,[-40 0]); axis image off; colormap gray; title('B-mode');
subplot(1,3,2); histogram(samples,40,'Normalization','pdf'); title('Amplitude');
subplot(1,3,3); histogram(intensity,40,'Normalization','pdf'); title('Intensity');
fprintf('Amplitude mean/std: %.3f\nIntensity mean/std: %.3f\n', ...
    mean(samples)/std(samples),mean(intensity)/std(intensity));
