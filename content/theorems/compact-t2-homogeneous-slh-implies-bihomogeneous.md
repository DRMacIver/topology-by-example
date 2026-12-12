---
name: Compact Hausdorff homogeneous strongly locally homogeneous spaces are bihomogeneous
kind: implication
hypotheses: [compact, t2, homogeneous, strongly-locally-homogeneous]
conclusion: bihomogeneous
status: lean
lean: TopologyByExample.HomeoGroups.bihomogeneous_of_compact_homogeneous_stronglyLocallyHomogeneous
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space that is both [homogeneous](../properties/homogeneous.md) and
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
is [bihomogeneous](../properties/bihomogeneous.md).

## Proof

Let $x,y\in X$. If $x=y$, the identity suffices. Otherwise choose a
homeomorphism $f:X\to X$ with $f(x)=y$.

*Distinct components.* Since
[components are intersections of clopen neighbourhoods](compact-t2-component-quasi-component.md),
there is a clopen set $U$ containing $y$ and missing $x$.
Then $A=f^{-1}(U)\setminus U$ is clopen, contains $x$ and is disjoint
from $f(A)$. The map equal to $f$ on $A$, to $f^{-1}$ on $f(A)$ and to
the identity elsewhere is a continuous involution interchanging $x$ and $y$.

*The same component.* Let $C$ be their common component. It is closed,
hence compact. The [maximal point argument for compact connected spaces](compact-connected-t2-slh-implies-strongly-2-homogeneous.md)
gives a point $p\in C$ such that $C\setminus\{p\}$ is connected.
By homogeneity a homeomorphism of $X$ takes $p$ to $y$. It carries $C$
onto itself, so $V=C\setminus\{y\}$ is connected.

For each $z\in V$, strong local homogeneity gives an open neighbourhood
$W$ of $z$ missing $y$ on which homeomorphisms fixing $X\setminus W$
act transitively. Each such homeomorphism fixes $y$ and therefore preserves
$C$. Thus $W\subseteq V$, so $V$ is open. The homeomorphisms fixing
$X\setminus V$ consequently have open orbits in $V$. Since $V$ is
connected, there is only one orbit. Both $f(y)$ and $x$ belong to $V$,
so some homeomorphism $g$ fixing $X\setminus V$ sends $f(y)$ to $x$.
Then $g\circ f$ interchanges $x$ and $y$. $\blacksquare$
