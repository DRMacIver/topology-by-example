---
name: Pseudonormality, countable-dimensional layers and simply connected neighbourhoods in the torsion criterion
kind: implication
hypotheses: [weakly-locally-simply-connected, finite-dimensional, aspherical, pseudonormal, t0, countably-metacompact, countable-dimensional]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
  (TopologyByExample.CWComplexes.SemilocallySimple.of_weak h1) .pseudo_layers
---
## Statement

Let $X$ be [weakly locally simply connected](../properties/weakly-locally-simply-connected.md),
[finite-dimensional](../properties/finite-dimensional.md) and
[aspherical](../properties/aspherical.md). Suppose also that $X$ is
[pseudonormal](../properties/pseudonormal.md).
If $X$ is [$T_0$](../properties/t0.md),
[countably metacompact](../properties/countably-metacompact.md) and
[countable-dimensional](../properties/countable-dimensional.md),
then $X$ has
[torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

[Every point specialises to a closed point](t0-countably-metacompact-countable-dimensional-closed-point.md)
because singleton closures are countably compact and each
zero-dimensional subspace meets a specialisation chain in at most
one point.

A closed singleton is countable. Hence it can be separated
by disjoint open neighbourhoods from a closed discrete set missing it.
The standard simplex is compact and metrizable, hence sequential.
Thus every singular simplex has
[image with compact closure](compact-closures-of-sequential-images.md).
Apply the [path refinement criterion](aspherical-refined-path-torsion.md)
using the simply connected neighbourhoods. $\blacksquare$
