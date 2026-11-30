---
name: A connected set off the vertical axis lies on one segment
status: lean
lean: TopologyByExample.Broom.slope_eq_of_isPreconnected
order: 1
---
## Statement

Let $S \subseteq C$ be connected, with $x > 0$ for every $(x, y) \in S$. Then any two points
$(x, y)$ and $(x', y')$ of $S$ have the same slope: $y/x = y'/x'$.

## Proof

A point $(x, y)$ of $C$ with $x > 0$ is $(t, ts)$ with $t = x > 0$ and $s \in T$, so its slope
$y/x$ is $s \in T$. The map $(x, y) \mapsto y/x$ is continuous on the set of points with $x > 0$,
so it maps $S$ onto a connected subset of $\mathbb{R}$ contained in the countable set $T$. A
connected subset of $\mathbb{R}$ with two points $u < v$ contains the whole interval $[u, v]$,
which is uncountable. So the image has at most one point, which is the claim. $\blacksquare$
