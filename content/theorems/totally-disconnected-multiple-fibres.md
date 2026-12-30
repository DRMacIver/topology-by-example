---
name: 'Repeated projections in locally connected Hausdorff subspaces'
kind: general
concerns:
  properties: [locally-connected, t2, totally-disconnected, has-isolated-point]
status: lean
lean: TopologyByExample.BoundaryGerms.isolated_collision
---
## Statement

Suppose $f:X\to Y$ is open, continuous and locally injective.
Assume the points of $Y$ with more than one preimage lie in a
[totally disconnected](../properties/totally-disconnected.md)
subset $A$ of $Y$. In any
[locally connected](../properties/locally-connected.md)
[Hausdorff](../properties/t2.md) subspace $Z\subseteq X$, two
distinct points of the same fibre are both isolated in $Z$.

## Proof

Let $x,y\in Z$ be distinct with $f(x)=f(y)$. Take disjoint
open neighbourhoods $U,V$ in $Z$ of $x,y$ respectively.
Write $V=Z\cap W$ with $W$ open in $X$.

The set $f[W]$ is an open neighbourhood of $f(x)$. Choose a
connected open neighbourhood $B$ of $x$ in $Z$ contained in
$U\cap f^{-1}(f[W])$, small enough that $f$ is injective there.
Each $z\in B$ lies outside $W$, but $f(z)\in f[W]$, so $f(z)$
has more than one preimage. Thus $f[B]$ is connected and lies
in $A$, forcing it to be a singleton. Injectivity gives
$B=\{x\}$. Interchanging $x$ and $y$ gives the other conclusion.
$\blacksquare$
