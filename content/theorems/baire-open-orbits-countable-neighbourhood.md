---
name: A point with a countable neighbourhood lies in the interior of its closure in a Baire space with open orbits
kind: general
concerns:
  properties: [open-orbits, baire, locally-countable]
status: lean
lean: TopologyByExample.OrbitDispersion.mem_interior_closure
---
## Statement

Let $X$ be a [Baire space](../properties/baire.md) with
[open homeomorphism orbits](../properties/open-orbits.md).
If $x$ has a countable neighbourhood, then
$x\in\operatorname{int}\overline{\{x\}}$.

## Proof

Intersect the interior of a countable neighbourhood of $x$ with the
orbit of $x$. The result is a countable nonempty open set and hence
is not meagre. Thus it contains a point $y$ whose singleton has closure
with nonempty interior. The nonempty open set $\operatorname{int}\overline{\{y\}}$
contains $y$, since every open set meeting $\overline{\{y\}}$ contains $y$.
A homeomorphism taking $y$ to $x$ gives the conclusion. $\blacksquare$
