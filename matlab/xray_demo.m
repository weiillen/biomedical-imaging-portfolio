% Toy two-energy attenuation model; illustrative coefficients, not clinical data.
clear; close all;
n=200; [x,y]=meshgrid(linspace(-1,1,n));
soft=2*double((x/0.85).^2+(y/0.85).^2<1);
bone=0.7*double(((x+0.2)/0.19).^2+(y/0.6).^2<1);
% Rows: low/high energy; columns: soft/bone effective attenuation (1/cm).
M=[0.3 0.9; 0.17 0.34];
A=M*[soft(:).';bone(:).']; T=exp(-A);
recovered=M\(-log(T));
figure('Name','Toy dual energy material decomposition');
imgs={reshape(T(1,:),n,n),reshape(T(2,:),n,n),reshape(recovered(1,:),n,n),reshape(recovered(2,:),n,n)};
labels={'Low-energy transmission','High-energy transmission','Soft-tissue basis','Bone basis'};
for k=1:4
    subplot(2,2,k); imagesc(imgs{k}); axis image off; colormap gray; title(labels{k});
end
