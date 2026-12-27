---
name: "A regular Gδ-diagonal under continuous injections"
kind: general
concerns: {properties: [regular-gdelta-diagonal]}
status: lean
lean: TopologyByExample.RegularGDeltaDiagonal.of_injective
---
## Statement

If $X$ admits a continuous injection into a space with [a regular Gδ-diagonal](../properties/regular-gdelta-diagonal.md), then $X$ has this property.

## Proof

Pull the neighbourhoods back along the product of the injection with itself. The inverse image of the diagonal is the diagonal. Each new closure lies in the inverse image of the original closure. $\blacksquare$
