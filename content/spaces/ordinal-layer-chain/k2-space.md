---
value: true
status: lean
lean: TopologyByExample.OrdinalLayerChain.generated
---
## Proof

Let $U$ have open inverse image under every continuous map from a compact
Hausdorff space. Its trace on $K$ is open there by
[compact generation of the ordinal layers](../ordinal-layers/k2-space.md)
and [inheritance by open subspaces](../../theorems/open-subspace-k2.md). Its trace
on $T$ is open too. Indeed each point has a decreasing countable
neighbourhood base of rays. If openness failed at a point of the trace,
we could choose a sequence outside the trace converging to that point.
This would give a continuous map from the compact Hausdorff space
$\omega+1$ with its order topology for which the inverse image of $U$ consists of the last point.

If $x\in U\cap K$, the constant sequence at any $t\in T$ converges
to $x$. The same test with $\omega+1$ forces $t\in U$. Thus $U$
satisfies the [definition of openness](index.md). $\blacksquare$
