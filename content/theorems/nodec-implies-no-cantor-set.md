---
name: Nodec spaces contain no Cantor set
kind: implication
hypotheses: [contains-cantor-set]
conclusion: ~nodec
status: lean
lean: TopologyByExample.ContainsCantorSet.not_nodec
---
## Statement

A space [containing a Cantor set](../properties/contains-cantor-set.md)
cannot be [nodec](../properties/nodec.md).

## Proof

Otherwise the Cantor set would be [nodec as a subspace](subspace-nodec.md).
It is compact Hausdorff, so it would have
[only finitely many nonisolated points](nodec-hausdorff-compact-nonisolated.md).
In fact every point is nonisolated, since changing a coordinate outside
any given finite list leaves the prescribed coordinates unchanged.
$\blacksquare$
