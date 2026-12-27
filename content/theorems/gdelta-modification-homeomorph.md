---
name: P-spaces are fixed by the $G_\delta$ modification
kind: general
concerns: {operators: [gdelta-modification], properties: [p-space]}
status: lean
lean: TopologyByExample.GDeltaModification.homeomorph
---
## Statement

For a [P-space](../properties/p-space.md) $X$ the identity from its [$G_\delta$ modification](../operators/gdelta-modification.md) $X_\delta$ to $X$
is a homeomorphism.

## Proof

The open sets of $X$ remain open in $X_\delta$. For the inverse
use the [lifting property](gdelta-modification-lift.md) for the identity on $X$. $\blacksquare$
