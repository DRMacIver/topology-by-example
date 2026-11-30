---
name: If a one-point compactification is completely regular, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.completely-regular, arg1.completely-regular]
status: lean
lean: TopologyByExample.completelyRegularSpace_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.completelyRegularSpace_of_onePoint"
---
## Statement

If $X^*$ is [completely regular](../properties/completely-regular.md), then so is $X$.

## Proof

The space $X$ is a subspace of $X^*$, so it is completely regular by the theorem that [subspaces of completely regular spaces are completely regular](subspace-completely-regular.md). $\blacksquare$

The converse fails. The [rational numbers](../spaces/rationals/index.md) $\mathbb{Q}$ are [metrizable](../spaces/rationals/metrizable.md), hence [Hausdorff](metrizable-implies-t2.md) and so [T₁](t2-implies-t1.md), and they are [not weakly locally compact](../spaces/rationals/weakly-locally-compact.md). They are [perfectly normal](metrizable-implies-perfectly-normal.md), so normal and [R₀](perfectly-normal-implies-r0.md), and hence [completely regular](normal-r0-implies-completely-regular.md). But $\mathbb{Q}^*$ is not completely regular, by the theorem that [the one-point compactification of a T₁ space is completely regular iff the space is Hausdorff and weakly locally compact](one-point-compactification-completely-regular-iff.md).
