---
name: 'Strict Fréchet selection in locally compact completely normal hereditarily paracompact spaces with a countable dispersion set'
kind: implication
hypotheses: [completely-normal, locally-compact, hereditarily-paracompact, has-countable-dispersion-set]
conclusion: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.NormalLimits.strict
lean_proof: >-
  @TopologyByExample.Alpha.NormalLimits.strict X t h1 h2 h3 (.inr (.inr (.inr h4)))
---
## Statement

Suppose a [completely normal](../properties/completely-normal.md)
[locally compact](../properties/locally-compact.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md) space
has [a countable dispersion set](../properties/has-countable-dispersion-set.md).
Then it is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

By the [specialization chain criterion](completely-normal-specialization-chains.md),
the generic points of each singleton closure form a relative $G_\delta$.
Apply the [selection theorem for hereditarily paracompact
spaces](completely-normal-paracompact-compact-selection.md). $\blacksquare$
