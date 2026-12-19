---
value: false
status: lean
lean: TopologyByExample.LiphamDoubled.DoubledUniformBridge.not_hasDispersionPoint
---
## Proof

We show that $Y \setminus \{y\}$ has a connected subset with at least two points
for every $y \in Y$.

If $y = p'$, the sheet $X$ is such a subset, and if $y = p$, the sheet $X'$ is.
Otherwise $y = q \in X \setminus \{p\}$. Since $X$ has
[no countable dispersion set](../uniform-bridge-tree/has-countable-dispersion-set.md),
$X \setminus \{q\}$ is not totally disconnected: it has a connected subset with
more than one point. Such a
subset of $X \setminus \{q\}$ is also a connected subset of $Y \setminus \{q\}$.
$\blacksquare$
