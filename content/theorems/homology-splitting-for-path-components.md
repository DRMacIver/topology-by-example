---
name: A union of path components gives a direct summand in singular homology
kind: general
concerns:
  properties: [path-connected, torsion-free-homology, trivial-first-homology]
status: lean
lean: TopologyByExample.ComponentInclusion.split_of_components
---
## Statement

Let $A$ be a nonempty union of path components of $X$. For every
commutative ring $R$ and every $n\ge 0$, the inclusion induces a split
injection $H_n(A;R)\to H_n(X;R)$.

## Proof

Fix $a\in A$. Send each point of $X\setminus A$ to $a$ and leave
$A$ fixed. The image of every singular simplex is path connected, so it
lies entirely in $A$ or entirely outside it. The composite of the
simplex with this function is therefore continuous in either case.
The [splitting criterion](homology-splitting-from-simplexwise-left-inverse.md)
applies. $\blacksquare$
