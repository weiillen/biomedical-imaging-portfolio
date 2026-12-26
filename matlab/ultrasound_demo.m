% Synthetic monostatic array: delay-and-sum, uniform vs Hann weights.
% Signal Processing Toolbox is needed for hilbert().
clear; close all;
c=1.5; fs=100; fc=7.5; % mm/us, samples/us, MHz
ne=65; pitch=0.15; el=((1:ne)-(ne+1)/2)*pitch;
t=0:1/fs:75;
targets=[0 25; 0 35; 0 45]; rf=zeros(numel(t),ne);
for j=1:ne
    for k=1:size(targets,1)
        tau=2*hypot(targets(k,1)-el(j),targets(k,2))/c;
        u=t-tau;
        rf(:,j)=rf(:,j)+(cos(2*pi*fc*u).*exp(-(u/0.12).^2)).';
    end
end
x=linspace(-5,5,161); z=linspace(20,50,1001);
[X,Z]=meshgrid(x,z);
weights=[ones(ne,1),0.5-0.5*cos(2*pi*(0:ne-1)'/(ne-1))];
figure('Name','Synthetic B-mode and apodization');
for k=1:2
    im=zeros(size(X));
    for j=1:ne
        delay=2*hypot(X-el(j),Z)/c;
        im=im+weights(j,k)*interp1(t,rf(:,j),delay,'linear',0);
    end
    env=abs(hilbert(im));
    db=20*log10(max(env/max(env(:)),eps));
    subplot(1,2,k); imagesc(x,z,db,[-45 0]); axis image; colormap gray;
    xlabel('Lateral (mm)'); ylabel('Depth (mm)'); colorbar;
    if k==1, title('Uniform aperture'); else, title('Hann aperture'); end
end
