function [Q,dQ,lam] = read_q(file,probe,lam0)
%READ_Q  Quality factor at wavelength lam0 (nm) from a saved Q-analysis result.
%   probe name of the time-monitor group: QA1..QA6, QB1..QB5, QC1, QC2
%   The resonances found by the monitor are sorted and interpolated at lam0.
s = load(file,probe); q = s.(probe); [lam,i] = sort(q.lambda(:)*1e9); a = q.Q(:); b = q.dQ(:); a = a(i); b = b(i); ok = isfinite(a) & a > 0; [l,j] = unique(lam(ok)); a = a(ok); b = b(ok);
Q = interp1(l,a(j),lam0); dQ = interp1(l,b(j),lam0); lam = l;
end
