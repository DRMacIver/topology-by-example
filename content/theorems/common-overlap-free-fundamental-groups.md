---
name: Free fundamental groups from a cover with a common overlap
kind: general
concerns:
  properties: [semilocally-simply-connected, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.FreeCharts.free_of_common_overlap
---
## Statement

Let $U_i$ be an open neighbourhood of each $i\in X$.
Suppose any two paths in the same $U_i$ with the same endpoints
are homotopic in $X$ relative to their endpoints.
If some $U_r$ contains $U_i\cap U_j$ for every $i\ne j$,
then all fundamental groups of $X$ are free.

## Proof

Fix $x\in X$ and put $G=\pi_1(X,x)$, with the last path traversed
written on the left. Choose a path from $x$ to each point of its path
component, taking the constant path at $x$. Close a path $p$ in this
component to a loop at $x$ by using the chosen paths at its endpoints,
and write $v(p)\in G$ for its class. Put $v(p)=1$ on other components.
The labels $v$ respect concatenation and homotopy relative to endpoints.

Choose a point in each path component of each $U_i$.
For $y\in U_i$ let $g_i(y)$ be the label of a path in $U_i$ from
$y$ to the chosen point of its component. This is well defined by
hypothesis. A path $p$ in $U_i$ from $y$ to $z$ has label
$g_i(z)^{-1}g_i(y)$.

Write $[a]$ for the generator indexed by $a$ in the free group $F(G)$.
Extend $g_r$ arbitrarily outside $U_r$ and set
$$
k_i(y)=[g_i(y)g_r(y)^{-1}]\,[g_r(y)].
$$
For a path $p$ in $U_i$ as above, use the lifted label
$k_i(z)^{-1}k_i(y)$, which projects to $v(p)$.
If $p$ is also in $U_j$ with $j\ne i$, then it lies in $U_r$.
Consequently $g_i(z)^{-1}g_i(y)=g_r(z)^{-1}g_r(y)$, and the two
letters corresponding to $g_i g_r^{-1}$ cancel. The same holds
for $j$, giving agreement of the lifted labels.

Subdivide any path into pieces lying in members of the cover and
multiply their lifted labels. Refining inside one member leaves
the product unchanged by cancellation. A common refinement and
agreement on overlaps give independence of the subdivision and
of the choices of members. For a homotopy relative to endpoints,
subdivide the parameter square into small rectangles, each mapped
into one member. Both routes between opposite corners of each
rectangle have the same lifted label. Comparing across the grid
gives equal products on the two paths.

Thus the lifted labels of loops give a homomorphism $G\to F(G)$.
Projection to $G$ is a left inverse, so $G$ is isomorphic to a
subgroup of a free group. It is free by the Nielsen–Schreier
theorem. $\blacksquare$
