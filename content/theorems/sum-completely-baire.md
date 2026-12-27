---
name: Complete Baireness of disjoint sums
kind: transfer
operator: sum
rule: iff-all
property: completely-baire
status: lean
lean: TopologyByExample.CompletelyBaire.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) of $X$ and $Y$ is [completely Baire](../properties/completely-baire.md)
if and only if both summands are completely Baire.

## Proof

The summands are closed, so they
[inherit complete Baireness](completely-baire-closed-embeddings.md).
Conversely, they form an [open cover](completely-baire-open-cover.md)
of the sum. $\blacksquare$
