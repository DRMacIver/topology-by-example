---
name: Under CH every P-space of weight at most continuum is well-based
kind: implication
hypotheses: [p-space, weight-at-most-c]
conclusion: well-based
axioms: [ch]
status: lean
lean: TopologyByExample.RadialMore.wellBased_of_ch
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Every
[P-space](../properties/p-space.md) of
[weight at most continuum](../properties/weight-at-most-c.md)
is [well-based](../properties/well-based.md).

## Proof

By CH we can assign distinct countable ordinals to the members
of a basis. For each $x$ and $\alpha<\omega_1$, intersect all
basic neighbourhoods of $x$ whose labels are at most $\alpha$.
Take an empty intersection to mean the whole space.

Each intersection is open because the space is a P-space and at
most countably many sets occur. The intersections decrease as
$\alpha$ increases. Each basic neighbourhood contains the intersection
at its own label, so the intersections form a neighbourhood base at $x$.
$\blacksquare$
