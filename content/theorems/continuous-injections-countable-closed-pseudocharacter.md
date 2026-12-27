---
name: "Countable closed pseudocharacter under continuous injections"
kind: general
concerns: {properties: [countable-closed-pseudocharacter]}
status: lean
lean: TopologyByExample.CountableClosedPseudocharacter.of_injective
---
## Statement

If $X$ admits a continuous injection into a space with [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md), then $X$ has this property.

## Proof

Pull the neighbourhoods back along the injection. The inverse image of a singleton is the corresponding singleton when the point lies in the image. Each new closure lies in the inverse image of the original closure. $\blacksquare$
