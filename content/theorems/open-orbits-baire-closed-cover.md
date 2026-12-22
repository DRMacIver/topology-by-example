---
name: Open orbits meet interiors in countable closed covers
kind: general
concerns:
  properties: [open-orbits, baire]
status: lean
lean: TopologyByExample.OrbitInteriors.move_to_interior
---
## Statement

Let $X$ be a [Baire space](../properties/baire.md) with
[open homeomorphism orbits](../properties/open-orbits.md). Suppose a countable family
of closed sets $F_i$ covers a dense $G_\delta$ subset of $X$. For each $x\in X$
there are an index $i$ and a homeomorphism $h$ of $X$ onto itself such that
$h(x)\in\operatorname{int}F_i$.

## Proof

The boundary of each $F_i$ is closed with empty interior. Removing these boundaries
from the given dense $G_\delta$ leaves a dense set by the Baire property, since all
the open sets in the intersection defining the $G_\delta$ are dense. Every remaining
point belongs to the interior of some $F_i$. The orbit of $x$ is nonempty and open,
so it contains such a point. $\blacksquare$
