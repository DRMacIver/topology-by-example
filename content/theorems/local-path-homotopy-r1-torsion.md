---
name: 'Local homotopy of parallel paths and torsion in R₁ spaces'
kind: implication
hypotheses: [local-path-homotopy, finite-dimensional, aspherical, r1]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths h1 .r1
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md)
and [aspherical](../properties/aspherical.md), with
[local homotopy of parallel paths](../properties/local-path-homotopy.md).
Suppose $X$ is [an $R_1$ space](../properties/r1.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The image $K$ of a singular simplex is compact. A point distinguishable
from each member of $K$ has an open neighbourhood disjoint from $K$,
by separating it from each member and taking a finite subcover of $K$.
Thus each point of $\overline K$ is indistinguishable from some point
of $K$. A finite open cover of $K$ drawn from any open cover of
$\overline K$ therefore covers the closure.
Apply the [torsion criterion for local homotopy of paths](aspherical-refined-path-torsion.md). $\blacksquare$
