---
name: "A regular Gδ-diagonal in countable products"
kind: general
concerns: {properties: [regular-gdelta-diagonal]}
status: lean
lean: TopologyByExample.RegularGDeltaDiagonal.pi
---
## Statement

A countable product of spaces with [a regular Gδ-diagonal](../properties/regular-gdelta-diagonal.md) has the same property.

## Proof

Use the open neighbourhoods determining the diagonal in each factor. Pull them back by the square of each coordinate projection. This gives countably many open sets. Their closures impose the required equality in every coordinate. $\blacksquare$
