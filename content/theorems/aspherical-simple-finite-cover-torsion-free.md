---
name: Torsion and finite open covers by simply connected sets
kind: general
concerns: {properties: [aspherical, simply-connected, torsion-free-fundamental-group]}
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_simple_cover
---
## Statement

Suppose an [aspherical space](../properties/aspherical.md) $X$ admits
a finite open cover $U_1,\ldots,U_m$ by
[simply connected](../properties/simply-connected.md) sets.
Then its [fundamental groups are torsion-free](../properties/torsion-free-fundamental-group.md).

## Proof

Fix $x\in X$. Paths in a single $U_i$ with common endpoints are homotopic
relative to their endpoints in $X$. As in the
[refined path construction](aspherical-refined-path-torsion.md),
give the path component of $x$ the locally path connected refinement and
take its universal path cover $E$. The refinement preserves homotopy groups.
Asphericity makes $E$ weakly contractible and hence acyclic.

Let $p:E\to X$ be the projection. The preimages $p^{-1}(U_i)$ are
invariant open sets. On each one we can label the sheets by the group
of deck transformations. Indeed, each $U_i$ that meets
the chosen component lies in it and remains path connected in the refined
topology. Choose a lift of one point and lift paths in $U_i$ from it. Two choices of path give
the same lifted endpoint, by the homotopy property above. This gives a
section on $U_i$. Its translates label the sheets, giving
locally constant equivariant labels on $p^{-1}(U_i)$.

Suppose a nonidentity element of finite order generates a cyclic subgroup
$H$ of the deck group. In each orbit of $H$ on the labels, choose a
representative $r$ and replace the label $hr$ by $h$. We now have a
cover of $E$ of multiplicity at most $m$ with locally constant equivariant
$H$-labels. The [periodic chain comparison](acyclic-covering-dimension-torsion.md)
from the subdivision step onwards gives a contradiction. Indeed the same
labelled cover works for the supports of all the chains, so we can carry
the comparison past the multiplicity bound. Thus the deck group, and
hence $\pi_1(X,x)$, is torsion-free. $\blacksquare$
