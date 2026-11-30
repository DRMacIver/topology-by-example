---
value: false
status: lean
lean: TopologyByExample.PostOfficeMetric.not_weaklyLocallyCompactSpace
---
We show that no neighbourhood $K$ of the origin is compact. Such a $K$ contains a ball
$B(0, \varepsilon)$. Put $c = \varepsilon / 4$ and $p_n = (c, c/(n+1))$ for $n \ge 0$. These
points are different from each other, and $c \le \|p_n\| \le 2c < \varepsilon$, so they lie in
$B(0, \varepsilon) \subseteq K$, and any two of them are at distance $\|p_m\| + \|p_n\| \ge 2c$.
An infinite set whose points are pairwise at distance at least $2c$ is closed and discrete; if
$K$ were compact, this set, being closed in $K$, would be compact and discrete, hence finite. So
$K$ is not compact. $\blacksquare$
