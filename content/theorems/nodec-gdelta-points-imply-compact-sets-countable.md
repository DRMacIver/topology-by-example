---
name: Compact subsets of nodec spaces with $G_\delta$ points
kind: implication
hypotheses: [nodec, gdelta-points]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.NodecSpace.compactSetsCountable
---
## Statement

A [nodec](../properties/nodec.md) space with
[$G_\delta$ points](../properties/gdelta-points.md) has
[only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Every compact subspace is [nodec](subspace-nodec.md) and
[Alster](sigma-compact-implies-alster.md), so its
[$G_\delta$ modification is Lindelöf](nodec-alster-imply-lindelof-gdelta-modification.md).
Its singletons remain $G_\delta$ sets on restriction. Thus the
subspace is [countable](lindelof-gdelta-modification-gdelta-points-implies-countable.md).
$\blacksquare$
