---
name: Basic disconnectedness in core-compact σ-discrete F-spaces with σ-compact neighbourhoods
kind: implication
hypotheses: [core-compact, locally-sigma-compact, sigma-discrete, f-space]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.FSpace.basicallyDisconnected_of_sigmaDiscrete_or_scattered
lean_proof: >-
  TopologyByExample.FSpace.basicallyDisconnected_of_sigmaDiscrete_or_scattered
  (.inr ⟨h1, h2⟩) (.inl h3)
---
## Statement

Every [core-compact](../properties/core-compact.md)
[locally σ-compact](../properties/locally-sigma-compact.md)
[σ-discrete](../properties/sigma-discrete.md)
[F-space](../properties/f-space.md) is
[basically disconnected](../properties/basically-disconnected.md).

## Proof

A cozero set is open. It is also
[closed under these assumptions](f-space-discrete-or-scattered-closed-cozeros.md),
so its closure is open. $\blacksquare$
