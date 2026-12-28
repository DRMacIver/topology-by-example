---
name: Compact-bounded T₁ cut-point spaces fail the $\Delta$ property
kind: implication
hypotheses: [compact-bounded, t1, cut-point-space]
conclusion: ~delta-set-space
status: lean
lean: TopologyByExample.CutPointSpace.not_delta_of_compactBounded
---
## Statement

A [compact-bounded](../properties/compact-bounded.md)
[$T_1$](../properties/t1.md) [cut-point space](../properties/cut-point-space.md) cannot be
a [$\Delta$-space](../properties/delta-set-space.md).

## Proof

The [$\Delta$ property passes to subspaces](delta-set-space-continuous-injections.md),
whereas [some compact subspace fails it](t1-compact-bounded-cut-point-compactum.md). $\blacksquare$
