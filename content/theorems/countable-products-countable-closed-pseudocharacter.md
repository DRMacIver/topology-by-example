---
name: "Countable closed pseudocharacter in countable products"
kind: general
concerns: {properties: [countable-closed-pseudocharacter]}
status: lean
lean: TopologyByExample.CountableClosedPseudocharacter.pi
---
## Statement

A countable product of spaces with [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md) has the same property.

## Proof

Use the open neighbourhoods determining individual points in each factor. Pull them back by the coordinate projections. This gives countably many open sets. Their closures impose the required equality in every coordinate. $\blacksquare$
