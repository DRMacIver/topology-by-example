---
name: Homogeneous totally separated spaces are strongly 2-homogeneous
kind: implication
hypotheses: [totally-separated, homogeneous]
conclusion: strongly-2-homogeneous
status: lean
lean: TopologyByExample.stronglyTwoHomogeneous_of_totallySeparated
---
## Statement

Every [homogeneous](../properties/homogeneous.md)
[totally separated](../properties/totally-separated.md) space is
[strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).

## Proof

First carry the first point of the source pair to the first point $p$
of the target pair by homogeneity. It remains to carry a point $x$ to
a point $y$ while fixing $p$, where both $x$ and $y$ differ from $p$.
We may assume $x$ and $y$ are distinct.

Choose a homeomorphism $f$ carrying $x$ to $y$. By total separation,
choose disjoint clopen neighbourhoods $U,V$ of $x,y$ respectively that
both miss $p$. Put $D=U\cap f^{-1}(V)$. Interchange the disjoint clopen
sets $D$ and $f(D)$ by $f$ and its inverse, fixing all other points.
This homeomorphism fixes $p$ and carries $x$ to $y$. $\blacksquare$
