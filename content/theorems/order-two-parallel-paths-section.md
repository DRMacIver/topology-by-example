---
name: 'A section onto the fundamental group from a cover of multiplicity two'
kind: general
concerns:
  properties: [local-path-homotopy, partial-lifts]
status: lean
lean: TopologyByExample.FreeCharts.section_of_orderTwo_cover
---
## Statement

Let $(U_i)_{i\in I}$ be an open cover of $X$ with at most two
indices at each point. Within any one $U_i$ suppose paths with the
same endpoints are homotopic rel endpoints in $X$.

For every $x\in X$, write $G=\pi_1(X,x)$. The homomorphism
$F(G)\to G$ taking each free generator to its label has a homomorphic
section.

## Proof

Use the [construction for a simply connected cover](order-two-simply-connected-cover-free-fundamental-groups.md)
with one change. In each $U_i$ choose a point in **each path component**.
For a point $y\in U_i$, define $g_i(y)$ using a path in $U_i$ from
$y$ to the chosen point of its component. The path value in $G$ is
independent of that choice of path, since the homotopy is required
in $X$. For a path from $y$ to $z$ in $U_i$ the same chosen point is
used at both ends, so the value is $g_i(z)^{-1}g_i(y)$.

These are exactly the increments used in the construction. The lifted
increments agree along paths in overlaps because at most two indices
occur there. Subdividing loops and homotopies as in that proof gives
a homomorphism to $F(G)$ projecting to the identity on $G$. $\blacksquare$
