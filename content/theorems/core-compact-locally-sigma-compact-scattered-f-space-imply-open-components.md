---
name: Open components in core-compact scattered F-spaces with σ-compact neighbourhoods
kind: implication
hypotheses: [core-compact, locally-sigma-compact, scattered, f-space]
conclusion: open-components
status: lean
lean: TopologyByExample.FSpace.openComponents_of_sigmaDiscrete_or_scattered
lean_proof: >-
  TopologyByExample.FSpace.openComponents_of_sigmaDiscrete_or_scattered
  (.inr ⟨h1, h2⟩) (.inr h3)
---
## Statement

Every [core-compact](../properties/core-compact.md)
[locally σ-compact](../properties/locally-sigma-compact.md)
[scattered](../properties/scattered.md)
[F-space](../properties/f-space.md) has
[open components](../properties/open-components.md).

## Proof

Every cozero set is [closed](f-space-discrete-or-scattered-closed-cozeros.md).
In a space with σ-compact neighbourhoods this
[makes components open](locally-sigma-compact-closed-cozeros-open-components.md).
$\blacksquare$
