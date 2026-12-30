---
name: 'Which subspaces admit a separable compression?'
order: 1
status: lean
lean: TopologyByExample.SplitLuzin.example_classification
---
## Statement

For each $A\subseteq X$ the following are equivalent.

1. $A$ has a [small diagonal](../../../properties/small-diagonal.md).
2. $A$ admits a [separable compression](../../../properties/separable-compression.md).
3. There are only countably many $s\in H$ with $s^-,s^+\in A$.

## Proof

Every subspace is [Lindelöf](../hereditarily-lindelof.md), so the
[split subspace criterion](../../../theorems/split-line-compression.md)
applies. Each individual side admits a compression by the label map. $\blacksquare$
