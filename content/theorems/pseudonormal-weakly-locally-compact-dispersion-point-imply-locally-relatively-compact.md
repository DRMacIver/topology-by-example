---
name: 'Pseudonormal weakly locally compact spaces with a dispersion point are locally relatively compact'
kind: implication
hypotheses: [pseudonormal, has-dispersion-point, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.MinimalCompact.weak_dispersion_point
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[weakly locally compact](../properties/weakly-locally-compact.md)
space with a [dispersion point](../properties/has-dispersion-point.md)
is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Each singleton closure contains a
[countable closed class](dispersion-point-small-closed-classes.md),
so [compact sets have compact closure](pseudonormal-small-closed-classes-compact-closures.md).
Thus the interior of any compact neighbourhood has compact closure. $\blacksquare$
