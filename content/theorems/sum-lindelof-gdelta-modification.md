---
name: Disjoint sums and Lindelöf $G_\delta$ modifications
kind: transfer
operator: sum
rule: iff-all
property: lindelof-gdelta-modification
status: lean
lean: TopologyByExample.LindelofGDeltaModification.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$
has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md) if and only if $X$ and $Y$ do.

## Proof

Both summands are [closed subspaces](lindelof-gdelta-modification-closed-subspaces.md).
Conversely apply the [union theorem](lindelof-gdelta-modification-countable-unions.md)
to the two inclusion maps. $\blacksquare$
