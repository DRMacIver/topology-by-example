---
name: Strong local homogeneity of powers of locally Euclidean groups
kind: general
concerns:
  properties: [admits-topological-group-structure, locally-euclidean, path-connected, strongly-locally-homogeneous]
status: lean
lean: TopologyByExample.GroupPowerCharts.slh
---
## Statement

Every power of a [path connected](../properties/path-connected.md)
[locally Euclidean](../properties/locally-euclidean.md)
[topological group](../properties/admits-topological-group-structure.md)
is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

Given a point and an open neighbourhood in the power, take a basic
neighbourhood inside it. Split off the finite set of coordinates it
restricts, writing the power as $A\times G$ and the neighbourhood as
$V\times G$. The group $A$ is
[completely regular](admits-group-implies-completely-regular.md) and
[locally Euclidean](finite-powers-locally-euclidean.md), so it is
[strongly locally homogeneous](regular-locally-euclidean-implies-strongly-locally-homogeneous.md).
Shrink $V$ to an open neighbourhood $U$ on which homeomorphisms fixing
the complement act transitively.

Take $(a,s),(b,t)\in U\times G$. A homeomorphism of $A$ supported in
$U$ moves $a$ to $b$. Apply it to the first coordinate, leaving the
second fixed. Choose a continuous $u:A\to[0,1]$ with $u(b)=0$ and
$u=1$ off $U$. In the path connected group $G$ choose a path $p$
from $ts^{-1}$ to the identity. Then
$$(x,y)\longmapsto (x,p(u(x))y)$$
is a homeomorphism, with inverse using the pointwise inverse of $p$.
It takes $(b,s)$ to $(b,t)$. Both homeomorphisms fix the complement
of $U\times G$, giving the required base. $\blacksquare$
