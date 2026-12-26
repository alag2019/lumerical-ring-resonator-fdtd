% Q versus ring-bus gap from the FDTD results stored in data\ (October 2017).
clear; close all; gap = 120:20:300; Q = zeros(1,10); dQ = Q; for i = 1:10, p = 'QA6'; if i < 6, p = 'QB1'; end, [Q(i),dQ(i)] = read_q(sprintf('data/data_strip_wp33_g%d.mat',i),p,738); end
f = fit_gap(gap,Q); figure('Color','w'); semilogy(gap,Q,'o',linspace(120,300,100),f.model(linspace(120,300,100)),'LineWidth',1.4); grid on; xlabel('gap (nm)'); ylabel('Q at 738 nm'); legend('3D FDTD','fit 1/Q = 1/Q_i + e^{-g/d}/Q_0','Location','southeast'); title('SiN ring, R = 6 \mum, 330 x 250 nm, TM'); saveas(gcf,'example.png');
fprintf('gap %d nm: Q = %.0f\n',[gap;Q]); fprintf('fit: Qi = %.0f, decay length %.1f nm\n',f.Qi,f.d);
