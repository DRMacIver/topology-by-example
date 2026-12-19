---
name: Torsion and finitely many exceptional specialisations
kind: general
concerns:
  properties: [aspherical, finite-dimensional, collectionwise-hausdorff, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_exceptions
---
## Statement

Suppose $X$ is [finite-dimensional](../properties/finite-dimensional.md)
and [aspherical](../properties/aspherical.md). Assume each point has an
open neighbourhood in which paths with common endpoints are homotopic
relative to their endpoints in $X$. Suppose also that a closed point
and a closed discrete set missing it always have disjoint open
neighbourhoods.

Let $B$ be a finite set such that every singleton closure contains
a closed point or meets $B$. Then $X$ has
[torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Fix $x\in X$ and suppose $\pi_1(X,x)$ has a nonidentity element
of finite order. Write $d$ for a finite bound on covering dimension. Use the
[refined path construction](aspherical-refined-path-torsion.md) to
obtain a map $p$ from an acyclic space to $X$ with locally constant
equivariant labels over suitable open sets. Pick one such open set
per point of $B$, and let $F$ be the complement of their union.
Every point of $F$ specialises to a closed point, since $F$ is
closed and misses $B$.

For each projected simplex $s$ in the finite part of the periodic
chain argument, restrict the domain to $s^{-1}(F)$. This closed
subspace of a standard simplex is compact and sequential. Its image
has closure in $F$ and hence has
[compact closure](compact-closures-of-sequential-images.md).
Cover the union of these compact closures by finitely many label
neighbourhoods. Add the complement of that union, shrink to
multiplicity at most $d+1$ and discard the member refining the
complement.

Restoring the chosen neighbourhoods of $B$ gives a family covering
all the required images with multiplicity at most $d+1+|B|$.
This bound is independent of the number of chain degrees. Taking the
chains through degree $d+1+|B|$ gives the same contradiction by
[periodic comparison](acyclic-covering-dimension-torsion.md). $\blacksquare$
