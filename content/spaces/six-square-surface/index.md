---
name: Six-square surface
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.CWSurface.pathConnected
    lean_proof: "(TopologyByExample.CWSurface.pathConnected false).nonempty"
lean:
  type: TopologyByExample.CWSurface.Space false
  module: TopologyByExample.Spaces.CWSurfaceProducts
forms:
  subject: the six-square surface
---
## Definition

Let $\Theta$ be the graph with vertices $P,Q$ and three edges $e_0,e_1,e_2$
joining them. Each edge is a copy of $I=[0,1]$ directed from $P$ to $Q$.
Write $C_j$ for the circle formed by the two edges other than $e_j$.

Take two disjoint copies $\Theta_L,\Theta_R$ of $\Theta$ and three cylinders
$C_j\times I$, one for each $j=0,1,2$. Identify $(x,0)$ with the copy of
$x$ in $\Theta_L$ and $(x,1)$ with its copy in $\Theta_R$. The **six-square
surface** is the resulting space with the quotient topology. Each cylinder
contributes two squares, one for each edge of $C_j$.

## Description

This [homogeneous](homogeneous.md), [aspherical](aspherical.md) surface
has [Euler characteristic $-2$](euler-characteristic-zero.md) and a
[fixed-point-free involution](homeomorphism-fixed-point-property.md).
Its [first homology](trivial-first-homology.md) is free abelian of rank
four. [Reversing one gluing](../twisted-six-square-surface/index.md)
introduces [torsion of order two](../twisted-six-square-surface/torsion-free-homology.md).
