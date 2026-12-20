---
name: Twisted six-square surface
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.CWSurface.pathConnected
    lean_proof: "(TopologyByExample.CWSurface.pathConnected true).nonempty"
lean:
  type: TopologyByExample.CWSurface.Space true
  module: TopologyByExample.Spaces.CWSurfaceProducts
forms:
  subject: the twisted six-square surface
---
## Definition

Let $\Theta$ be the graph with vertices $P,Q$ and three edges $e_0,e_1,e_2$
joining them. Each edge is a copy of $I=[0,1]$ directed from $P$ to $Q$.
Let $\tau$ reverse the parameter on every edge, interchanging $P$ and $Q$.
Write $C_j$ for the circle formed by the two edges other than $e_j$.

Take two disjoint copies $\Theta_L,\Theta_R$ of $\Theta$ and three cylinders
$C_j\times I$, one for each $j=0,1,2$. Identify $(x,0)$ with the copy of
$x$ in $\Theta_L$. At the other end identify $(x,1)$ with the copy in
$\Theta_R$ of $\tau(x)$ for $j=0$ and of $x$ for $j=1,2$.
The **twisted six-square surface** is the resulting space with the quotient
topology. The two edges of each $C_j$ give two squares in its cylinder.

## Description

The twist changes [first homology](trivial-first-homology.md) from the
[free abelian group of rank four](../six-square-surface/trivial-first-homology.md)
to $\mathbb Z^3\oplus\mathbb Z/2\mathbb Z$. This
[aspherical](aspherical.md), [homogeneous](homogeneous.md) surface has
[Euler characteristic $-2$](euler-characteristic-zero.md) and a
[fixed-point-free involution](homeomorphism-fixed-point-property.md).
