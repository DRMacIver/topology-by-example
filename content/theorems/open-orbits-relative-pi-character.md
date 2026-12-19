---
name: Open orbits spread finite subcover bounds to all points
kind: general
concerns:
  properties: [countable-pi-character, strategically-k-menger, k1-space, pseudoradial, open-orbits]
status: lean
lean: TopologyByExample.CoverGames.relative_of_pi_openOrbits
---
## Statement

Let $X$ be [strategically $k$-Menger](../properties/strategically-k-menger.md)
with [countable $\pi$-character](../properties/countable-pi-character.md).
Assume $X$ is a [$k_1$-space](../properties/k1-space.md) or
[pseudoradial](../properties/pseudoradial.md).
If $X$ has [open orbits](../properties/open-orbits.md), every point has
an open neighbourhood $V$ such that every open cover of $X$ has a finite
subfamily covering $V$.

## Proof

Apply the [open set lemma](open-relative-region-pi-character.md)
inside the orbit of the given point $x$, obtaining a nonempty open
set $W$ with the required covering property. A homeomorphism of $X$
takes a point of $W$ to $x$. Its image of $W$ has the same property,
as one sees by pulling back an open cover. $\blacksquare$
