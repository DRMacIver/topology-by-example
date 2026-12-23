---
value: true
status: lean
lean: TopologyByExample.KInterval.pseudocompactSpace
---
Let $f : I_K \to \mathbb{R}$ be continuous for the K-topology. We show that $f$ is continuous for the usual Euclidean topology on $[-2, 2]$.

*Points $y \ne 0$.* The K-topology and the Euclidean topology have the same neighbourhood filter at every point outside $K$, and at $y = 1/n \in K$ the open intervals around $y$ avoiding $1/(n+1)$ and (when $n \ge 2$) $1/(n-1)$ agree in both topologies since $y \in K$ is not removed from a neighbourhood containing it. Hence $f$ is continuous at every $y \ne 0$ for the Euclidean topology.

*The point $y = 0$.* Fix $\varepsilon > 0$. Since $0 \notin K$, continuity of $f$ at $0$ in the K-topology gives $\delta > 0$ such that $|f(z) - f(0)| < \varepsilon / 2$ for every $z \in [-2, 2] \setminus K$ with $|z| < \delta$. Let $y \in [-2, 2]$ satisfy $|y| < \delta$. If $y \notin K$, then $|f(y) - f(0)| < \varepsilon / 2 < \varepsilon$. If $y \in K$, then $y \in (-2, 2)$ and $f$ is Euclidean-continuous at $y$, so there exists $\eta > 0$ such that $|f(z) - f(y)| < \varepsilon / 2$ whenever $z \in [-2, 2]$ and $|z - y| < \eta$. Set $r = \min(\eta, \delta - |y|, y + 2, 2 - y) > 0$. Because $K$ is countable, there exists $z \in (y - r, y + r) \setminus K$. Then $z \in [-2, 2]$, $|z| < \delta$, and $|z - y| < \eta$, so by the triangle inequality $|f(y) - f(0)| < \varepsilon$.

Thus $f$ is continuous on the compact Euclidean interval $[-2, 2]$, so its range is compact and hence bounded. Therefore $I_K$ is pseudocompact. $\blacksquare$
