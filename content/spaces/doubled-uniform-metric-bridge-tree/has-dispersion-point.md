---
value: false
status: lean
lean: TopologyByExample.LiphamDoubled.DoubledUniformMetricBridge.not_hasDispersionPoint
---
## Proof

We show that $Y \setminus \{y\}$ has a connected subset with at least two points
for every $y \in Y$.

If $y = p'$, the sheet $X$ is such a subset, and if $y = p$, the sheet $X'$ is.
Otherwise $y = q \in X \setminus \{p\}$. The set $X \setminus \{q\}$
[has a connected subset with more than one point](../uniform-metric-bridge-tree/has-dispersion-point.md). Such a
subset of $X \setminus \{q\}$ is also a connected subset of $Y \setminus \{q\}$.
$\blacksquare$
