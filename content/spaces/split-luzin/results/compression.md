---
name: 'A subspace has a small diagonal exactly when it retains countably many pairs'
order: 1
status: lean
lean: TopologyByExample.SplitLuzin.example_classification
---
## Statement

Let $X$ be the [split Luzin subgroup](../index.md) with labels in $H$.
For each $A\subseteq X$ the following are equivalent.

1. $A$ has a [small diagonal](../../../properties/small-diagonal.md).
2. $A$ admits a [separable compression](../../../properties/separable-compression.md).
3. There are only countably many $s\in H$ with $s^-,s^+\in A$.

## Proof

Every subspace is [Lindelöf](../hereditarily-lindelof.md), so the
[split subspace criterion](../../../theorems/split-line-compression.md)
applies. Each individual side admits a compression by the label map. $\blacksquare$
