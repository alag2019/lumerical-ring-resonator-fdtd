g = 100:20:300; f = fit_gap(g,1./(1/5000+1/3*exp(-g/25))); assert(abs(f.Qi/5000-1) < 1e-3 && abs(f.d/25-1) < 1e-3 && abs(f.critical_gap-25*log(5000/3)) < 0.1,'gap fit');
for i = 1:10, p = 'QA6'; if i < 6, p = 'QB1'; end, Q = read_q(sprintf('data/data_strip_wp33_g%d.mat',i),p,738); assert(isfinite(Q) && Q > 0,'stored data %d',i); end
t = fileread('run_gap_sweep.lsf'); assert(sum(t == '(') == sum(t == ')') && sum(t == '{') == sum(t == '}'),'script brackets'); disp('PASS lumerical-ring-resonator-fdtd');
