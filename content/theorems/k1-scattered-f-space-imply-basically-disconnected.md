---
name: Basic disconnectedness in scattered $k_1$ F-spaces
kind: implication
hypotheses: [k1-space, scattered, f-space]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.FSpace.basicallyDisconnected_of_sigmaDiscrete_or_scattered
lean_proof: >-
  TopologyByExample.FSpace.basicallyDisconnected_of_sigmaDiscrete_or_scattered
  (.inl h1) (.inr h2)
---
## Statement

Every [scattered](../properties/scattered.md)
[$k_1$-space](../properties/k1-space.md) that is an
[F-space](../properties/f-space.md) is
[basically disconnected](../properties/basically-disconnected.md).

## Proof

Under these hypotheses [cozero sets are closed](f-space-discrete-or-scattered-closed-cozeros.md).
Each cozero set is open, so its closure is open as well. $\blacksquare$
