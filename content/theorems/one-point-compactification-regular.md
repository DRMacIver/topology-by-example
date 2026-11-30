---
name: If a one-point compactification is regular, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.regular, arg1.regular]
status: lean
lean: TopologyByExample.regularSpace_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.regularSpace_of_onePoint"
---
## Statement

If $X^*$ is [regular](../properties/regular.md), then so is $X$.

## Proof

The space $X$ is a subspace of $X^*$, so it is regular by the theorem that [subspaces of regular spaces are regular](subspace-regular.md). $\blacksquare$

The converse fails. The [rational numbers](../spaces/rationals/index.md) $\mathbb{Q}$ are [metrizable](../spaces/rationals/metrizable.md), hence [Hausdorff](metrizable-implies-t2.md) and so [T₁](t2-implies-t1.md), and they are [not weakly locally compact](../spaces/rationals/weakly-locally-compact.md). They are [regular](metrizable-implies-regular.md), but $\mathbb{Q}^*$ is not, by the theorem that [the one-point compactification of a T₁ space is regular iff the space is Hausdorff and weakly locally compact](one-point-compactification-regular-iff.md).
