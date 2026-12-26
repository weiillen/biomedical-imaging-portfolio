% Synthetic CT phantom; Radon transform and standard reconstruction filters.
% Requires Image Processing Toolbox.
clear; close all;
n=128; [x,y]=meshgrid(linspace(-1,1,n));
p=double((x/0.8).^2+(y/0.9).^2<1) + ...
    0.7*double(((x-0.3)/0.16).^2+((y+0.2)/0.21).^2<1) - ...
    0.65*double(((x+0.2)/0.22).^2+((y-0.25)/0.15).^2<1);
th=0:180/202:180-180/202;
[S,r]=radon(p,th);
figure('Name','Synthetic CT');
subplot(2,4,1); imagesc(p); axis image off; title('Phantom');
subplot(2,4,2); imagesc(th,r,S); xlabel('Angle (deg)'); ylabel('Detector index'); title('Sinogram');
filters={'None','Ram-Lak','Shepp-Logan','Cosine','Hamming','Hann'};
for i=1:numel(filters)
    im=iradon(S,th,'linear',filters{i},1,n);
    subplot(2,4,i+2); imagesc(im); axis image off; title(filters{i});
end
colormap gray;
