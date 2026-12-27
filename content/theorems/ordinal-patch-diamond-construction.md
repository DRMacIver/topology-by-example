---
name: 'Diamond gives compact ordinal patches with countable extent and a $G_\delta$-diagonal'
kind: general
concerns:
  properties: [countable-extent, gdelta-diagonal]
axioms: [diamond]
status: lean
lean: TopologyByExample.OrdinalPatches.exists_of_diamond
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Gruenhage, Generalized metrizable spaces, Theorem 2.3 and Question 2.4(1), p. 473'
    note: 'Motivation for the diagonal and extent requirements. Theorem 2.3(1) gives such a space without patches, and 2.3(2) a pseudocompact one under CH. The construction here uses diamond.'
---
## Statement

Assume [diamond](../axioms/diamond.md). There is a system of
[compact ordinal patches](../families/ordinal-patches/index.md)
with a table of labels giving independent neighbourhoods
and with a ladder inside a patch in every uncountable subset.

## Proof

Take a diamond sequence $(D_\alpha)$.
Choose a [matching table](ordinal-patch-rows.md) and
[join compact blocks](ordinal-patch-joining.md) at eligible
stages. The independent relative neighbourhoods are
neighbourhoods in the patch topology.
Every uncountable set contains the [guess at an eligible stage](ordinal-patch-guessing.md)
and hence a ladder in the corresponding patch.
These are the [diagonal](../families/ordinal-patches/results/diagonal.md)
and [countable extent](../families/ordinal-patches/results/extent.md)
criteria. $\blacksquare$
