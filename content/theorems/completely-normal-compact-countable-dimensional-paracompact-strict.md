---
name: 'Strict Fréchet selection in locally compact completely normal hereditarily paracompact spaces of countable dimension'
kind: implication
hypotheses: [completely-normal, locally-compact, hereditarily-paracompact, countable-dimensional]
conclusion: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.NormalLimits.strict
lean_proof: >-
  @TopologyByExample.Alpha.NormalLimits.strict X t h1 h2 h3 (.inr (.inr (.inl h4)))
---
## Statement

Suppose a [completely normal](../properties/completely-normal.md)
[locally compact](../properties/locally-compact.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md) space
has [countable dimension](../properties/countable-dimensional.md).
Then it is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

By the [specialization chain criterion](completely-normal-specialization-chains.md),
the generic points of each singleton closure form a relative $G_\delta$.
Apply the [selection theorem for hereditarily paracompact
spaces](completely-normal-paracompact-compact-selection.md). $\blacksquare$
