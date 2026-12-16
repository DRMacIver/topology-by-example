---
value: false
status: lean
lean: TopologyByExample.ThinBridgeTree.meagre
lean_proof: "not_not.mpr TopologyByExample.ThinBridgeTree.meagre"
---
The points of depth at most $n$ form a closed set. The inverse image
in any bridge of the full tree is the whole bridge or a subset of the
closed discrete set of ports.

Suppose a nonempty open set meets the points of depth at least $n$.
This intersection is open, so it contains a parent in $P$. A neighbourhood
of this parent contains a child in its retained bridge, by the
neighbourhood condition at the lower port. Thus the open set meets the
points of depth at least $n+1$. By induction each nonempty open set
contains vertices of unbounded depth. The closed sets above are nowhere
dense and cover $X$. $\blacksquare$
