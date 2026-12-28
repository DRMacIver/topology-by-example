---
name: Compact-bounded T₁ cut-point spaces are never σ-discrete
kind: implication
hypotheses: [compact-bounded, t1, cut-point-space]
conclusion: ~sigma-discrete
status: lean
lean: TopologyByExample.CutPointSpace.not_sigmaDiscrete_of_compactBounded
---
## Statement

A [compact-bounded](../properties/compact-bounded.md)
[$T_1$](../properties/t1.md) [cut-point space](../properties/cut-point-space.md) cannot be
[σ-discrete](../properties/sigma-discrete.md).

## Proof

The space contains a
[compact subspace that is not σ-discrete](t1-compact-bounded-cut-point-compactum.md).
Since [σ-discreteness passes to subspaces](continuous-injection-sigma-discrete.md),
it fails on the whole space. $\blacksquare$
