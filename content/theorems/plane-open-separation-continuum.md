---
name: A continuum outside two disjoint plane opens
kind: general
status: lean
lean: TopologyByExample.PlaneRectangle.exists_compact_connected_outside
---
## Statement

For any two disjoint nonempty open subsets $U,V$ of $\mathbb R^2$, there
is a nondegenerate compact connected set contained in
$\mathbb R^2\setminus(U\cup V)$.

## Proof

The difference between the distances to the closed complements of $U$ and $V$
is continuous, positive on $U$, negative on $V$, and zero precisely outside
their union. Embed a sufficiently thin closed rectangle between one point
of each open set, with its two end edges contained in those sets. The pulled-back
function has opposite strict signs on those edges.

Its zero set cannot be totally disconnected. Otherwise, compactness and a
clopen neighbourhood basis would allow a continuous second function equal to
$-1$ and $1$ on the other pair of opposite edges and nonzero on the zero set.
Urysohn's lemma supplies this function after separating the two edge
intersections by a clopen subset of the zero set. The resulting complex-valued
function would have no zero and would have opposite strict signs of its real
and imaginary parts on the two pairs of opposite edges.

A continuous square root exists for a nonvanishing complex-valued function
on the rectangle. Its imaginary part has constant sign along the bottom and
left edges, and its real part has constant sign along the right and top edges.
Both coordinate signs therefore agree at the bottom-right and top-left
corners. Their product cannot have the opposite signs required of the
imaginary part of the original function. This contradiction proves the claim
about the zero set.

Take the closure of a nontrivial connected subset of that zero set and map
it back into the plane. The image is compact, connected and nondegenerate,
and lies outside $U\cup V$. $\blacksquare$
