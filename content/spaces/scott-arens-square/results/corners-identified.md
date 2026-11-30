---
name: Continuous real functions take the same value at the two corners
status: lean
lean: TopologyByExample.ScottArensSquare.eq_of_continuous
order: 2
---
## Statement

Every continuous function $f : X \to \mathbb{R}$ satisfies $f(L) = f(R)$.

## Proof

Suppose $f(L) \ne f(R)$ and let $\varepsilon = |f(L) - f(R)|/5 > 0$. By continuity choose
$\delta_L, \delta_R > 0$ with $|f - f(L)| < \varepsilon$ on $U_{\delta_L}(L)$ and
$|f - f(R)| < \varepsilon$ on $U_{\delta_R}(R)$. Since $Q_{1/2}$ is dense in $(0, 1)$,
there is $h \in Q_{1/2}$ with $0 < h < \min(\delta_L, \delta_R)$; let $m = (\tfrac12, h) \in M$, and choose
$\delta_m > 0$ with $|f - f(m)| < \varepsilon$ on $U_{\delta_m}(m)$. Since $f$ is continuous, if
$|f - c| < \varepsilon$ on a set, then $|f - c| \le \varepsilon$ on its closure.

Since $Q_{1/4}$ is dense in $(0, 1)$, there is $b \in Q_{1/4}$ with $b < \delta_L$ and
$|b - h| < \delta_m$ (possible since $0 < h < \delta_L$); let $u = (\tfrac14, b) \in S$. Every square $U_\eta(u)$ contains a
point of $S$ with $x < \tfrac14$ and height less than $\delta_L$, a point of $U_{\delta_L}(L)$;
and a point of $S$ with $\tfrac14 < x < \tfrac12$ and height within $\delta_m$ of $h$, a
point of the strip $U_{\delta_m}(m)$. So $u$ lies in the closures of $U_{\delta_L}(L)$ and of
$U_{\delta_m}(m)$, and $|f(u) - f(L)| \le \varepsilon$ and $|f(u) - f(m)| \le \varepsilon$.

In the same way, with a point $u' = (\tfrac34, b')$, $b' \in Q_{3/4}$, and $R$ in place of $u$
and $L$,
$|f(u') - f(R)| \le \varepsilon$ and $|f(u') - f(m)| \le \varepsilon$. Hence
$$|f(L) - f(R)| \le |f(L) - f(u)| + |f(u) - f(m)| + |f(m) - f(u')| + |f(u') - f(R)| \le 4\varepsilon,$$
which contradicts $|f(L) - f(R)| = 5\varepsilon > 0$. $\blacksquare$
