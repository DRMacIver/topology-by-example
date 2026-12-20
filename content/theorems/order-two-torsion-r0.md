---
name: Local control of paths and torsion in R₀ spaces of dimension at most one
kind: general
concerns:
  properties: [r0, dim-at-most-one, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.TailDimension.r0_torsionFree
---
## Statement

Suppose $X$ is an [R₀](../properties/r0.md) space of
[dimension at most one](../properties/dim-at-most-one.md) and every point has
an open neighbourhood in which any two paths with common endpoints are
homotopic in $X$ relative to their endpoints. Then $X$ has
[torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

*Refining over compact sets.* Fix a compact set $K\subseteq X$.
Consider a decreasing family of closed sets $D_F$ indexed by finite subsets
of $X$, with empty intersection. Write $C$ for the intersection of the
closures of all open sets containing some $D_F$. By compactness, some
$D_M$ misses $K$. We show it also misses $\overline{K\cap C}$.

Suppose $z\in D_M\cap\overline{K\cap C}$. For each $x\in K\cap C$, the
closures of $x$ and $z$ lie in $X\setminus D_M$ and $D_M$, respectively,
by the [R₀ axiom](../properties/r0.md). Choose $F$ containing $M$ with
$z\notin D_F$. Then $D_F$ misses both point closures. These three
pairwise disjoint closed sets have open neighbourhoods $U_x,V_x,W_x$,
respectively, with empty triple intersection. Indeed, cover $X$ by the
complements of their pairwise unions and shrink to multiplicity at most
two. Each closed set lies in the only member that can cover it.

Since $C\subseteq\overline{W_x}$, the open set $U_x\cap V_x$ misses $C$.
Finitely many $U_x$ cover the compact set $K\cap C$. The intersection of
the corresponding $V_x$ is a neighbourhood of $z$ missing $K\cap C$,
a contradiction. The [two shrinkings lemma](dimension-one-two-shrinkings.md)
now gives a finite open refinement of any open neighbourhood assignment
covering $K$ with multiplicity at most two throughout $X$.

*Excluding torsion.* In the [periodic chain argument](dimension-one-refined-path-torsion.md),
a fundamental group element of order $m>1$ gives three chains in the
universal cover of the path component with its refined topology.
Take $K$ to be the union of the projected images of their finitely many
simplices, which is compact. Apply the refinement just proved to the
neighbourhoods carrying equivariant labels, and pull the refining sets
back to the cover. This gives the required multiplicity bound over all
three chains, so the same comparison gives $m\mid 1$, a contradiction.
$\blacksquare$
