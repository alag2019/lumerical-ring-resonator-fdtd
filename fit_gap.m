function f = fit_gap(gap,Q)
%FIT_GAP  Fit 1/Q = 1/Qi + (1/Q0)*exp(-gap/d) to loaded Q versus gap.
%   f.Qi intrinsic Q, f.Q0, f.d decay length (unit of gap), f.critical_gap where the
%   coupling Q equals Qi, f.model function handle Q(gap)
y = 1./Q(:); g = gap(:); best = inf;
for d0 = (max(g)-min(g))*[0.1 0.2 0.4 0.8], [p,e] = fminsearch(@(p) err(p,g,y),log(d0),optimset('Display','off','TolX',1e-10,'TolFun',1e-14)); if e < best, best = e; q = p; end, end
[~,c] = err(q,g,y); f.d = exp(q); f.Qi = 1/c(1); f.Q0 = 1/c(2); f.critical_gap = -f.d*log(c(1)/c(2)); f.model = @(x) 1./(c(1)+c(2)*exp(-x/f.d));
end
function [e,c] = err(p,g,y)
M = [ones(size(g)) exp(-g/exp(p))]./y; c = lsqnonneg(M,ones(size(y))); e = sum((M*c-1).^2);    % relative residuals
end
