---
name: Free fundamental groups from a simply connected cover of multiplicity at most two
kind: general
concerns:
  properties: [simply-connected, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.isFreeGroup_fundamental_of_orderTwo_cover
---
## Statement

Suppose $X$ has an open cover $(U_i)_{i\in I}$ by
[simply connected](../properties/simply-connected.md) sets, with at most
two indices at each point. Then $\pi_1(X,x)$ is free for every $x\in X$.

## Proof

Fix $x$ and write $G=\pi_1(X,x)$. Let $q:F(G)\to G$ send the letter
$[a]$ of the free group to $a$. The cover lets us carry out the
[partial lift construction](order-two-partial-lifts.md) simultaneously
for all loops and all homotopies. We obtain a homomorphism splitting $q$.

Choose paths from $x$ to the points in its path component, using the
constant path for $x$. For a path $p$ in this component let $v(p)\in G$
be the class of the loop obtained by going out to its source, following
$p$ and returning from its target along the chosen path in reverse.
Set $v(p)=1$ in the other components. These values multiply under
concatenation, with the first factor traversed last.

Fix a point in each $U_i$. For $y\in U_i$, let $g_i(y)$ be the value
of a path in $U_i$ from $y$ to the chosen point. Simple connectivity
makes this well defined. Thus a path from $y$ to $z$ in $U_i$ has
value $g_i(z)^{-1}g_i(y)$.

For each $y$ choose an index $j$ containing $y$, depending only on
the set of such indices, and put
$$
k_i(y)=[g_i(y)g_j(y)^{-1}]\,[g_j(y)]\qquad(y\in U_i).
$$
This projects to $g_i(y)$. On an overlap of two distinct members, $j$
is fixed and is one of the two indices. For a path in the overlap
from $y$ to $z$, the equality of the two expressions for its value
gives $g_i(z)g_j(z)^{-1}=g_i(y)g_j(y)^{-1}$ for either index $i$.
Hence $k_i(z)^{-1}k_i(y)$ reduces to $[g_j(z)]^{-1}[g_j(y)]$ in both
cases.

Subdivide a loop into pieces lying in single members of the cover and
multiply these lifted increments, placing each successive one on the
left. Further subdivisions preserve the product by cancellation, so
agreement on overlaps gives the same product for any two subdivisions
by passing to a common refinement. In a based homotopy take a fine
rectangular grid whose rectangles each map into a single member.
The two routes between opposite corners of each rectangle give equal
products. Across the whole grid the vertical sides contribute the
identity, so homotopic loops give equal products.

Concatenating subdivisions now gives a homomorphism $G\to F(G)$.
Projection by $q$ recovers the class of each loop. Thus $G$ embeds in
a free group and is free by the Nielsen–Schreier theorem. $\blacksquare$
