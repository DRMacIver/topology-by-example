---
name: Basic disconnectedness in σ-discrete $k_1$ F-spaces
kind: implication
hypotheses: [k1-space, sigma-discrete, f-space]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.FSpace.basicallyDisconnected_of_sigmaDiscrete_or_scattered
lean_proof: >-
  TopologyByExample.FSpace.basicallyDisconnected_of_sigmaDiscrete_or_scattered
  (.inl h1) (.inl h2)
---
## Statement

Every [σ-discrete](../properties/sigma-discrete.md)
[$k_1$-space](../properties/k1-space.md) that is an
[F-space](../properties/f-space.md) is
[basically disconnected](../properties/basically-disconnected.md).

## Proof

Every cozero set is [closed](f-space-discrete-or-scattered-closed-cozeros.md),
so its closure is the cozero set itself and is open. $\blacksquare$
