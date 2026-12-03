---
name: Arbitrarily fine chain covers
status: lean
lean: TopologyByExample.PseudoArcConstruction.chainable
---
## Statement

For every $\varepsilon > 0$, there is a finite open chain in $\mathbb{R}^2$
covering $P$ whose mesh is less than $\varepsilon$.

## Proof

Choose a stage $n \ge 1$ whose metric crookedness bound $1/(n + 1)$ is at most
$\varepsilon/2$. Taking $i = j$ in the metric crookedness condition for $C_n$
forces $k = l = i$, so $d(x, y) < 1/(n + 1) \le \varepsilon/2$ for any two
points $x, y$ in the same link of $C_n$. Every link of $C_n$ therefore has
diameter at most $\varepsilon/2 < \varepsilon$, so $C_n$ is a finite open chain
in $\mathbb{R}^2$ covering $P$ with mesh less than $\varepsilon$. $\blacksquare$
