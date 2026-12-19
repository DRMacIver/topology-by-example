---
name: Torsion in preregular weakly locally simply connected aspherical spaces
kind: implication
hypotheses: [weakly-locally-simply-connected, finite-dimensional, aspherical, r1]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
  (TopologyByExample.CWComplexes.SemilocallySimple.of_weak h1) .r1
---
## Statement

Let $X$ be [weakly locally simply connected](../properties/weakly-locally-simply-connected.md),
[finite-dimensional](../properties/finite-dimensional.md) and
[aspherical](../properties/aspherical.md). If $X$ is
[$R_1$](../properties/r1.md),
then $X$ has
[torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Let $K$ be the compact image of a singular simplex. Any point
distinguishable from every point of $K$ has a neighbourhood missing
$K$, by separating it from each point and taking a finite subcover.
Thus each point of $\overline K$ is indistinguishable from some point
of $K$. Every open cover of $\overline K$ has a finite subfamily
covering $K$, and that subfamily covers $\overline K$ too.
Apply the [path refinement criterion](aspherical-refined-path-torsion.md)
using the simply connected neighbourhoods. $\blacksquare$
