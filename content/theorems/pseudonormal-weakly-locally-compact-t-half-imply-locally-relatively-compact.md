---
name: 'Pseudonormal weakly locally compact $T_{1/2}$ spaces are locally relatively compact'
kind: implication
hypotheses: [pseudonormal, weakly-locally-compact, t-half]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.MinimalCompact.weak_half
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[weakly locally compact](../properties/weakly-locally-compact.md)
[$T_{1/2}$](../properties/t-half.md) space is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Every point [specialises to a closed point](t-half-closed-specialisations.md).
Thus [compact sets have compact closure](pseudonormal-small-closed-classes-compact-closures.md).
Take the interior of a compact neighbourhood at each point.
Its closure is a closed subset of a compact set, hence compact. $\blacksquare$
