---
name: "$\\Delta$-spaces contain no Cantor set"
kind: implication
hypotheses: [delta-set-space]
conclusion: ~contains-cantor-set
status: lean
lean: TopologyByExample.DeltaSetSpace.not_containsCantorSet
---
## Statement

No [$\Delta$-space](../properties/delta-set-space.md) contains
a [Cantor set](../properties/contains-cantor-set.md).

## Proof

A Cantor copy would be a compact Hausdorff
[$\Delta$-space](delta-set-space-continuous-injections.md), so it would be
[scattered](countably-compact-urysohn-delta-set-space-imply-scattered.md).
This is [impossible](contains-cantor-set-not-scattered.md). $\blacksquare$
