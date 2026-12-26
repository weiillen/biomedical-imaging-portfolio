% Synthetic phantom; illustrates DC offset and phase-encoding undersampling.
clear; close all;
n=256; [x,y]=meshgrid(linspace(-1,1,n));
p=0.7*double((x/0.68).^2+(y/0.83).^2<1);
p=p-0.3*double(((x-0.2)/0.18).^2+((y+0.22)/0.3).^2<1);
p=p+0.4*double(((x+0.22)/0.15).^2+((y-0.22)/0.17).^2<1);
K=fft2(ifftshift(p));
Kbad=K+1.5+0.5i; % constant added to each complex k-space sample
% Estimate the offset using a deliberately added known reference value.
corrected=Kbad-(1.5+0.5i);
under=corrected; under(2:2:end,:)=0;
images={abs(fftshift(ifft2(Kbad))),abs(fftshift(ifft2(corrected))),abs(fftshift(ifft2(under)))};
titles={'DC offset','Offset corrected','Every other k-space row'};
figure('Name','Synthetic MRI reconstruction');
for k=1:3
    subplot(1,3,k); imagesc(images{k},[0 1.2]); axis image off;
    colormap gray; title(titles{k});
end
