---
name: 'Local homotopy of parallel paths and torsion in pseudonormal spaces with a torsion homeomorphism group with compact point closures'
kind: implication
hypotheses: [local-path-homotopy, compact-point-closures, finite-dimensional, aspherical, pseudonormal, torsion-homeomorphism-group]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths h1
  (TopologyByExample.CompactPointClosures.simplex_pseudo h2
    TopologyByExample.CompactPointClosures.fibres_torsion)
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md)
and [aspherical](../properties/aspherical.md), with
[local homotopy of parallel paths](../properties/local-path-homotopy.md).
Assume $X$ has [compact point closures](../properties/compact-point-closures.md).
Suppose $X$ is [pseudonormal](../properties/pseudonormal.md) and the [homeomorphism group](../properties/torsion-homeomorphism-group.md) is a torsion group.
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Every permutation of a class of indistinguishable points extends by the
identity to a homeomorphism, since it preserves each open set.
An infinite class would admit a permutation of infinite order by
shifting a sequence indexed by $\mathbb Z$ and fixing all remaining
points. Thus each class is finite.
The image of every singular simplex is compact and so has
[compact closure](pseudonormal-countable-classes-compact-closures.md).
Apply the [torsion criterion for local homotopy of paths](aspherical-refined-path-torsion.md). $\blacksquare$
