---
name: Lindelöf $G_\delta$ modifications imply the γ property
kind: implication
hypotheses: [lindelof-gdelta-modification]
conclusion: gamma-space
status: lean
lean: TopologyByExample.LindelofGDeltaModification.omegaGamma
---
## Statement

Every space with a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md) is a [γ-space](../properties/gamma-space.md).

## Proof

Its modification is a [P-space](gdelta-modification-p-space.md),
so has the [γ property](lindelof-p-space-implies-gamma-space.md).
Pass to the [continuous image](gamma-space-continuous-images.md)
under the identity back to the original topology. $\blacksquare$
