---
name: Open components in core-compact σ-discrete F-spaces with σ-compact neighbourhoods
kind: implication
hypotheses: [core-compact, locally-sigma-compact, sigma-discrete, f-space]
conclusion: open-components
status: lean
lean: TopologyByExample.FSpace.openComponents_of_sigmaDiscrete_or_scattered
lean_proof: >-
  TopologyByExample.FSpace.openComponents_of_sigmaDiscrete_or_scattered
  (.inr ⟨h1, h2⟩) (.inl h3)
---
## Statement

Every [core-compact](../properties/core-compact.md)
[locally σ-compact](../properties/locally-sigma-compact.md)
[σ-discrete](../properties/sigma-discrete.md)
[F-space](../properties/f-space.md) has
[open components](../properties/open-components.md).

## Proof

The [closedness of all cozero sets](f-space-discrete-or-scattered-closed-cozeros.md)
gives open components by the
[σ-compact neighbourhood argument](locally-sigma-compact-closed-cozeros-open-components.md).
$\blacksquare$

In particular, a [star-Lindelöf](../properties/star-lindelof.md) space
under these hypotheses is [functionally countable](star-lindelof-f-space-discrete-scattered-real-images.md).
