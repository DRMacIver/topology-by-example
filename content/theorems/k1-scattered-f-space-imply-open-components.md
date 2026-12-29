---
name: Open components in scattered $k_1$ F-spaces
kind: implication
hypotheses: [k1-space, scattered, f-space]
conclusion: open-components
status: lean
lean: TopologyByExample.FSpace.openComponents_of_sigmaDiscrete_or_scattered
lean_proof: >-
  TopologyByExample.FSpace.openComponents_of_sigmaDiscrete_or_scattered
  (.inl h1) (.inr h2)
---
## Statement

Every [scattered](../properties/scattered.md)
[$k_1$-space](../properties/k1-space.md) that is an
[F-space](../properties/f-space.md) has
[open components](../properties/open-components.md).

## Proof

The [closedness of cozero sets](f-space-discrete-or-scattered-closed-cozeros.md)
and the [$k_1$ criterion](closed-cozeros-k1-open-components.md)
give the conclusion. $\blacksquare$
