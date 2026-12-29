---
name: Open components in σ-discrete $k_1$ F-spaces
kind: implication
hypotheses: [k1-space, sigma-discrete, f-space]
conclusion: open-components
status: lean
lean: TopologyByExample.FSpace.openComponents_of_sigmaDiscrete_or_scattered
lean_proof: >-
  TopologyByExample.FSpace.openComponents_of_sigmaDiscrete_or_scattered
  (.inl h1) (.inl h2)
---
## Statement

Every [σ-discrete](../properties/sigma-discrete.md)
[$k_1$-space](../properties/k1-space.md) that is an
[F-space](../properties/f-space.md) has
[open components](../properties/open-components.md).

## Proof

All cozero sets are [closed](f-space-discrete-or-scattered-closed-cozeros.md).
Thus [compact coherence makes each component open](closed-cozeros-k1-open-components.md).
$\blacksquare$
