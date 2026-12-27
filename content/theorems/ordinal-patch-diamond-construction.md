---
name: 'Compact ordinal patches with countable extent and a $G_\delta$-diagonal'
kind: general
concerns:
  properties: [countable-extent, gdelta-diagonal]
axioms: [diamond]
status: lean
lean: TopologyByExample.OrdinalPatches.exists_of_diamond
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Gruenhage, Generalized metrizable spaces, Theorem 2.3(2) and Question 2.4(1), author copy p. 5'
    note: 'Motivation for the diagonal and extent requirements. The theorem cited there gives a pseudocompact example under CH. The patch construction here uses diamond and precedes the addition of isolated points.'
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
