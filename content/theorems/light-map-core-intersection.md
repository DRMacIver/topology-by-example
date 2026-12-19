---
name: Common intersections of connected sets under light maps
kind: general
status: lean
lean: TopologyByExample.coreIntersection_of_light
concerns:
  properties: [connected, totally-disconnected]
  spaces: [cantor-tree-metric-amalgam]
---
## Statement

Let $f:X\to Y$ be continuous with
[totally disconnected](../properties/totally-disconnected.md) fibres.
Suppose $D\subseteq Y$ has the following property. Any two
[connected](../properties/connected.md) subsets of $Y$ with at least
two points each have a common point in $D$.

If the fibre over each point of $D$ has at most one point, then any two
connected subsets of $X$ with at least two points each have a common
point in $f^{-1}(D)$.

## Proof

Let $A,B$ be two such subsets of $X$. Neither can lie in a single fibre
since the fibres are totally disconnected. Hence $f(A)$ and $f(B)$ are
connected sets with at least two points each. Take a common point
$y\in f(A)\cap f(B)\cap D$. A point of $A$ mapping to $y$ and a point
of $B$ mapping to $y$ must coincide by the fibre assumption. This gives
a point of $A\cap B\cap f^{-1}(D)$. $\blacksquare$
