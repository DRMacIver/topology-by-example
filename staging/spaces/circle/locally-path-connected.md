---
value: true
status: lean
lean: TopologyByExample.Circle.locallyPathConnectedSpace
---
Let $z = e^{i\theta} \in S^1$ and let $N$ be a neighbourhood of $z$. The open arcs
$A = \{e^{it} : |t - \theta| < \delta\}$, $0 < \delta \le \pi$, form a base of
neighbourhoods at $z$, so one of them lies in $N$. Any two points $e^{is}$ and
$e^{it}$ of $A$, with $|s - \theta| < \delta$ and $|t - \theta| < \delta$, are
joined by the path $u \mapsto e^{i((1 - u)s + ut)}$, $u \in [0, 1]$, which stays in
$A$ because $|(1 - u)s + ut - \theta| \le (1 - u)|s - \theta| + u|t - \theta| < \delta$.
So $A$ is a path connected neighbourhood of $z$ inside $N$. $\blacksquare$
