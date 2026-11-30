---
name: If a one-point compactification is completely normal, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.completely-normal, arg1.completely-normal]
status: lean
lean: TopologyByExample.completelyNormalSpace_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.completelyNormalSpace_of_onePoint"
---
## Statement

If $X^*$ is [completely normal](../properties/completely-normal.md), then so is $X$.

## Proof

The space $X$ is a subspace of $X^*$, so it is completely normal by the theorem that [subspaces of completely normal spaces are completely normal](subspace-completely-normal.md). $\blacksquare$

The converse fails. The [rational numbers](../spaces/rationals/index.md) $\mathbb{Q}$ are [metrizable](../spaces/rationals/metrizable.md), hence [Hausdorff](metrizable-implies-t2.md) and so [T₁](t2-implies-t1.md), and they are [not weakly locally compact](../spaces/rationals/weakly-locally-compact.md). They are [perfectly normal](metrizable-implies-perfectly-normal.md), hence [completely normal](perfectly-normal-implies-completely-normal.md). But $\mathbb{Q}^*$ is not normal, by the theorem that [the one-point compactification of a T₁ space is normal iff the space is Hausdorff and weakly locally compact](one-point-compactification-normal.md), so it is [not completely normal](completely-normal-implies-normal.md).
