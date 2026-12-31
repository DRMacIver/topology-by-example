---
name: '$\alpha_1$ in completely normal locally compact hereditarily paracompact spaces of countable tightness'
kind: implication
hypotheses: [completely-normal, locally-compact, hereditarily-paracompact, countable-tightness]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.NormalLimits.selection
lean_proof: >-
  (@TopologyByExample.Alpha.NormalLimits.selection X t h1 h2 h3 (@TopologyByExample.Alpha.NormalLimits.generic_of_tight X t h1 h4)).1
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[completely normal](../properties/completely-normal.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
space of [countable tightness](../properties/countable-tightness.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

By [countable tightness on the specialization chains](completely-normal-specialization-chains.md),
the generic points in each singleton closure form a relative $G_\delta$.
The [selection theorem](completely-normal-paracompact-compact-selection.md)
gives $\alpha_1$. $\blacksquare$
