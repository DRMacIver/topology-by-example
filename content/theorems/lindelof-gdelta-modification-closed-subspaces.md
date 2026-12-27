---
name: Closed subspaces and Lindelöf $G_\delta$ modifications
kind: general
concerns: {properties: [lindelof-gdelta-modification]}
status: lean
lean: TopologyByExample.LindelofGDeltaModification.of_closedEmbedding
---
## Statement

If $X$ has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md), every closed subspace does too.

## Proof

Its inclusion [induces the topology and has $F_\sigma$ range](lindelof-gdelta-modification-inducing.md). $\blacksquare$
