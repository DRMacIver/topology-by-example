---
name: If a one-point compactification is perfectly normal, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.perfectlyNormalSpace_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_onePoint"
---
## Statement

If $X^*$ is [perfectly normal](../properties/perfectly-normal.md), then so is $X$.

## Proof

The space $X$ is a subspace of $X^*$, so it is perfectly normal by the theorem that [subspaces of perfectly normal spaces are perfectly normal](subspace-perfectly-normal.md). $\blacksquare$

The converse fails. The [rational numbers](../spaces/rationals/index.md) $\mathbb{Q}$ are [metrizable](../spaces/rationals/metrizable.md), hence [Hausdorff](metrizable-implies-t2.md) and so [T₁](t2-implies-t1.md), and they are [not weakly locally compact](../spaces/rationals/weakly-locally-compact.md). They are [perfectly normal](metrizable-implies-perfectly-normal.md). But $\mathbb{Q}^*$ is not normal, by the theorem that [the one-point compactification of a T₁ space is normal iff the space is Hausdorff and weakly locally compact](one-point-compactification-normal.md), so it is not [perfectly normal](../properties/perfectly-normal.md).
