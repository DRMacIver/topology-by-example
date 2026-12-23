---
name: Well-based
role: secondary
cross_ids:
  pi-base: P000174
lean: TopologyByExample.RadialMore.WellBased X
lean_invariant: TopologyByExample.RadialMore.well_iff
forms:
  adjective: well-based
  predicate: is well-based
  negation: is not well-based
  plural: are well-based
  plural_negation: are not well-based
---
## Definition

A space is **well-based** if at every point $x$ there is a neighbourhood
base well-ordered by reverse inclusion. Equivalently, there are
neighbourhoods $U_\alpha$ of $x$ indexed by the ordinals below some
$\lambda$, with $U_\beta\subseteq U_\alpha$ for $\alpha<\beta<\lambda$,
such that every neighbourhood of $x$ contains some $U_\alpha$.

## Motivation

In a well-based space every point has a neighbourhood base that is well-ordered by reverse inclusion. This generalises [first countability](../theorems/first-countable-implies-well-based.md) to longer sequences of neighbourhoods, and it implies being [radial](../theorems/well-based-implies-radial.md). It holds in every [ordinal space](../theorems/ordinal-space-implies-well-based.md). The [one-point extension of $\omega_1$](../spaces/omega-one-plus-one/index.md) is well-based but not first countable. For [countably tight](../theorems/well-based-countable-tightness-implies-first-countable.md) spaces, and for spaces whose [points are $G_\delta$ sets](../theorems/well-based-gdelta-points-implies-first-countable.md), the two properties agree.
