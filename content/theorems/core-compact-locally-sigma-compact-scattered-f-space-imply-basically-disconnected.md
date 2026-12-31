---
name: Basic disconnectedness in core-compact scattered F-spaces with σ-compact neighbourhoods
kind: implication
hypotheses: [core-compact, locally-sigma-compact, scattered, f-space]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.FSpace.basicallyDisconnected_of_sigmaDiscrete_or_scattered
lean_proof: >-
  TopologyByExample.FSpace.basicallyDisconnected_of_sigmaDiscrete_or_scattered
  (.inr ⟨h1, h2⟩) (.inr h3)
---
## Statement

Every [core-compact](../properties/core-compact.md)
[locally σ-compact](../properties/locally-sigma-compact.md)
[scattered](../properties/scattered.md)
[F-space](../properties/f-space.md) is
[basically disconnected](../properties/basically-disconnected.md).

## Proof

Under these hypotheses every cozero set
[is closed](f-space-discrete-or-scattered-closed-cozeros.md).
Its closure is therefore the cozero set itself, which is open.
$\blacksquare$
