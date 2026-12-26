---
value: true
status: lean
lean: TopologyByExample.PilotWeak.fixedPointProperty
---
Let $f$ be a continuous self-map. The image of the common edge is
compact. Its projection to the star meets only finitely many punctured
spokes. Otherwise one point from each of infinitely many such spokes
would form an infinite closed discrete subspace of a compact set, by
the weak topology.

Retain the corresponding squares and at least one square, and collapse
every other square horizontally onto the common edge. The resulting
finite union is a retract of a cube. To see this, identify the finite
star with the union of the coordinate segments in $[0,1]^m$ and retract
the cube onto them by sending the $i$th coordinate to
$\max(0,x_i-\sum_{j\ne i}x_j)$. At most one coordinate remains
positive, and every coordinate segment is fixed. Leave the height
coordinate unchanged.

By Brouwer's theorem the restriction of $f$ to the finite union,
followed by the collapse, has a fixed point. A fixed point off the
common edge must already be fixed by $f$, since the collapse sends
all omitted squares onto the edge. On the edge the collapse leaves
the image under $f$ unchanged. $\blacksquare$
