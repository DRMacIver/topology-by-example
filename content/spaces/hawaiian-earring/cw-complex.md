---
value: false
status: lean
lean: TopologyByExample.CWComplexes.hawaiianEarring_not_cw
---
Deleting a point from a compact CW-complex leaves only finitely many
connected components. Indeed, there are finitely many cells. Each open cell
missing the point stays connected, and the punctured open cell containing
the point is a finite union of connected sets. In ball coordinates, take
the intersections with the two strict half-spaces on either side of each
coordinate hyperplane through the point. These convex sets cover the
punctured ball, which is empty in dimension zero.

The earring is [compact](compact.md), but on deleting the origin the first
coordinate of [inversion](results/inversion.md) is continuous and takes
precisely the values $(n+1)/2$ for $n\ge 0$. This infinite discrete image
forces infinitely many components. $\blacksquare$
