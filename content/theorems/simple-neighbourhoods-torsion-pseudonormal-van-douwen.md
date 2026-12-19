---
name: Pseudonormality, the D-space property and simply connected neighbourhoods in the torsion criterion
kind: implication
hypotheses: [weakly-locally-simply-connected, finite-dimensional, aspherical, pseudonormal, van-douwen-d-space]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
  (TopologyByExample.CWComplexes.SemilocallySimple.of_weak h1) (.pseudo_dSpace h5)
---
## Statement

Let $X$ be [weakly locally simply connected](../properties/weakly-locally-simply-connected.md),
[finite-dimensional](../properties/finite-dimensional.md) and
[aspherical](../properties/aspherical.md). Suppose also that $X$ is
[pseudonormal](../properties/pseudonormal.md).
If $X$ is a
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md),
then $X$ has
[torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Fix $x$ and assign the whole space to each point of $\overline{\{x\}}$
and its complement to every other point. A closed discrete kernel
must meet $\overline{\{x\}}$ to cover $x$. Its points are closed,
so $x$ specialises to a closed point.

A closed singleton is countable. Hence it can be separated
by disjoint open neighbourhoods from a closed discrete set missing it.
The standard simplex is compact and metrizable, hence sequential.
Thus every singular simplex has
[image with compact closure](compact-closures-of-sequential-images.md).
Apply the [path refinement criterion](aspherical-refined-path-torsion.md)
using the simply connected neighbourhoods. $\blacksquare$
