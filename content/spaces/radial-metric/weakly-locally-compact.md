---
value: false
status: lean
lean: TopologyByExample.RadialMetric.not_weaklyLocallyCompactSpace
---
We show that no neighbourhood $K$ of the origin is compact. Such a $K$ contains a ball
$B(0, \varepsilon)$, which is the Euclidean disc of radius $\varepsilon$, since
$d(x, 0) = \|x\|$. Put $c = \varepsilon / 4$ and $p_n = (c, c/(n+1))$ for $n \ge 0$. These points
lie on different lines through the origin, and $c \le \|p_n\| \le 2c < \varepsilon$; so they lie in
$K$ and any two of them are at distance $\|p_m\| + \|p_n\| \ge 2c$. An infinite set whose points
are pairwise at distance at least $2c$ is closed and discrete; were $K$ compact, this set would be
compact and discrete, hence finite. So $K$ is not compact. $\blacksquare$
