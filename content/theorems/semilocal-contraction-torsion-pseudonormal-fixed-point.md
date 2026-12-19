---
name: Pseudonormality, the fixed point property and semilocal contractions in the torsion criterion
kind: implication
hypotheses: [semilocally-contractible, finite-dimensional, aspherical, pseudonormal, fixed-point-property]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
  (TopologyByExample.CWComplexes.SemilocallySimple.of_semiContractible h1) .pseudo_fixed
---
## Statement

Let $X$ be [semilocally contractible](../properties/semilocally-contractible.md),
[finite-dimensional](../properties/finite-dimensional.md) and
[aspherical](../properties/aspherical.md). Suppose also that $X$ is
[pseudonormal](../properties/pseudonormal.md).
If $X$ has the
[fixed point property](../properties/fixed-point-property.md),
then $X$ has
[torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

The fixed point property ensures that
[every point specialises to a closed point](fixed-point-property-closed-specialization.md).

A closed singleton is countable. Hence it can be separated
by disjoint open neighbourhoods from a closed discrete set missing it.
The standard simplex is compact and metrizable, hence sequential.
Thus every singular simplex has
[image with compact closure](compact-closures-of-sequential-images.md).
Apply the [path refinement criterion](aspherical-refined-path-torsion.md)
using the local contractions. $\blacksquare$
