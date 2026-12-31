---
name: 'First countability in locally compact completely normal hereditarily Lindelöf spaces of countable dimension'
kind: implication
hypotheses: [completely-normal, locally-compact, hereditarily-lindelof, countable-dimensional]
conclusion: first-countable
status: lean
lean: TopologyByExample.Alpha.NormalLimits.first_of_lindelof
lean_proof: >-
  @TopologyByExample.Alpha.NormalLimits.first_of_lindelof X t h1 h2 h3 (.inr (.inr (.inl h4)))
---
## Statement

Suppose a [completely normal](../properties/completely-normal.md)
[locally compact](../properties/locally-compact.md)
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space
has [countable dimension](../properties/countable-dimensional.md).
Then it is [first countable](../properties/first-countable.md).

## Proof

By the [specialization chain criterion](completely-normal-specialization-chains.md),
the generic points of each singleton closure form a relative $G_\delta$.
The whole space is a hereditarily Lindelöf neighbourhood of each
point. Thus [separating incomparable points](completely-normal-locally-lindelof-character.md)
gives first countability. $\blacksquare$
