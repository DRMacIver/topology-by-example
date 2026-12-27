---
name: The $G_\delta$ modification commutes with binary products
kind: general
concerns: {operators: [gdelta-modification], properties: [p-space]}
status: lean
lean: TopologyByExample.GDeltaModification.prodHomeomorph
---
## Statement

The [$G_\delta$ modification](../operators/gdelta-modification.md) $(X\times Y)_\delta$
is homeomorphic to $X_\delta\times Y_\delta$ by the identity map.

## Proof

The two projections [remain continuous](gdelta-modification-maps.md),
so the forward map is continuous. Conversely $X_\delta\times Y_\delta$
is a [product of two P-spaces](product-p-space.md), hence a P-space.
Its continuous identity map into $X\times Y$ therefore
[lifts](gdelta-modification-lift.md) to a continuous map into
$(X\times Y)_\delta$. $\blacksquare$
