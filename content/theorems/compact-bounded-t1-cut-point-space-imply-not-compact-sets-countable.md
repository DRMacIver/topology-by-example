---
name: Uncountable compact sets in compact-bounded T₁ cut-point spaces
kind: implication
hypotheses: [compact-bounded, t1, cut-point-space]
conclusion: ~compact-sets-countable
status: lean
lean: TopologyByExample.CutPointSpace.uncountable_compact
---
## Statement

A [compact-bounded](../properties/compact-bounded.md)
[$T_1$](../properties/t1.md) [cut-point space](../properties/cut-point-space.md) contains
an [uncountable compact set](../properties/compact-sets-countable.md).

## Proof

Some [compact subspace is not σ-discrete](t1-compact-bounded-cut-point-compactum.md).
It must be uncountable since
[countable spaces are σ-discrete](countable-implies-sigma-discrete.md). $\blacksquare$
