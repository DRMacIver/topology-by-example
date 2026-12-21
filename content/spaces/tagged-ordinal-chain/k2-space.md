---
value: true
status: lean
lean: TopologyByExample.TaggedChain.generated
---
## Proof

Suppose $U$ has open inverse image under every continuous map from
a compact Hausdorff space. Its trace on $K$ is open by
[compact generation of the ordinal layers](../ordinal-layers/k2-space.md)
and [inheritance by open subspaces](../../theorems/open-subspace-k2.md).
Every sequence converging to a point of $U$ is eventually in $U$,
by testing with the ordinal interval $[0,\omega]$. This gives
openness on $T$ since each point there has a countable neighbourhood
base.

Whenever every neighbourhood of $q\in U$ contains $p$, the constant
sequence at $p$ converges to $q$, so $p\in U$. This enforces both
[tag conditions](index.md) and forces $T\subseteq U$ if $U$ meets
$L$. Thus $U$ is open. $\blacksquare$
