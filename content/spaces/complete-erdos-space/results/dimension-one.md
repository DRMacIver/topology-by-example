---
name: Small inductive dimension one
status: lean
lean: TopologyByExample.CompleteErdos.smallInductiveDimension_eq_one
references:
- source: erdos-1940
  locator: pp. 734–736
---
## Statement

Complete Erdős space has small inductive dimension exactly one. Here small inductive dimension at most one means that there is a basis of open sets with zero-dimensional frontiers.

## Proof

Every metric ball has frontier contained in its sphere. The [sphere theorem](spheres.md) makes each sphere zero-dimensional, so the ball frontier is zero-dimensional as a subspace. Metric balls form a basis, giving small inductive dimension at most one. The [failure of zero-dimensionality](../zero-dimensional.md) supplies the lower bound. $\blacksquare$
