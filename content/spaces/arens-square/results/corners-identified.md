---
name: Continuous real functions take the same value at the two corners
status: lean
lean: TopologyByExample.ArensSquare.eq_of_continuous
order: 2
---
## Statement

Every continuous function $f : X \to \mathbb{R}$ satisfies $f(L) = f(R)$.

## Proof

Suppose $f(L) \ne f(R)$ and let $\varepsilon = |f(L) - f(R)|/5 > 0$. By continuity choose
$\delta_L, \delta_R > 0$ with $|f - f(L)| < \varepsilon$ on $U_{\delta_L}(L)$ and
$|f - f(R)| < \varepsilon$ on $U_{\delta_R}(R)$. Choose a rational $r$ with
$0 < r\sqrt2 < \min(\delta_L, \delta_R, 1)$, let $m = (\tfrac12, r\sqrt2) \in M$, and choose
$\delta_m > 0$ with $|f - f(m)| < \varepsilon$ on $U_{\delta_m}(m)$. Since $f$ is continuous, if
$|f - c| < \varepsilon$ on a set, then $|f - c| \le \varepsilon$ on its closure.

Choose a rational $b$ with $0 < b < \min(\delta_L, 1)$ and $|b - r\sqrt2| < \delta_m$ (possible
since $0 < r\sqrt2 < \min(\delta_L, 1)$), and let $u = (\tfrac14, b) \in S$. Every square $U_\eta(u)$ contains a
point of $S$ with $x < \tfrac14$ and height less than $\delta_L$, a point of $U_{\delta_L}(L)$;
and a point of $S$ with $\tfrac14 < x < \tfrac12$ and height within $\delta_m$ of $r\sqrt2$, a
point of the strip $U_{\delta_m}(m)$. So $u$ lies in the closures of $U_{\delta_L}(L)$ and of
$U_{\delta_m}(m)$, and $|f(u) - f(L)| \le \varepsilon$ and $|f(u) - f(m)| \le \varepsilon$.

In the same way, with a point $u' = (\tfrac34, b')$ and $R$ in place of $u$ and $L$,
$|f(u') - f(R)| \le \varepsilon$ and $|f(u') - f(m)| \le \varepsilon$. Hence
$$|f(L) - f(R)| \le |f(L) - f(u)| + |f(u) - f(m)| + |f(m) - f(u')| + |f(u') - f(R)| \le 4\varepsilon,$$
which contradicts $|f(L) - f(R)| = 5\varepsilon > 0$. $\blacksquare$
