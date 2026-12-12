---
value: false
status: lean
lean: TopologyByExample.BellLadder.not_perfectlyNormalSpace
---
## Proof

For $\alpha<\omega_1$, take the [truncation](index.md) of $g_\varnothing$
at $\alpha$. This gives an embedding of $\omega_1$ into the bounded part.
Indeed, each coordinate of the truncation is constant or the indicator of a
clopen ray $(\beta,\omega_1)$. The coordinate $(\beta,\varnothing)$ is
exactly this indicator, so the map is injective. These rays and their
complements generate the order topology, since $[0,\gamma)$ is the union of
$[0,\beta]$ for $\beta<\gamma$. But
[$\omega_1$ is not perfectly normal](../omega-one/perfectly-normal.md), and
[perfect normality passes to subspaces](../../theorems/subspace-perfectly-normal.md). $\blacksquare$
