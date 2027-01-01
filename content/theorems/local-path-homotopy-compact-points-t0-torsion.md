---
name: 'Local homotopy of parallel paths and torsion in pseudonormal T₀ spaces with compact point closures'
kind: implication
hypotheses: [local-path-homotopy, compact-point-closures, finite-dimensional, aspherical, pseudonormal, t0]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths h1
  (TopologyByExample.CompactPointClosures.simplex_pseudo h2
    TopologyByExample.CompactPointClosures.fibres_t0)
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md)
and [aspherical](../properties/aspherical.md), with
[local homotopy of parallel paths](../properties/local-path-homotopy.md).
Assume $X$ has [compact point closures](../properties/compact-point-closures.md).
Suppose $X$ is [pseudonormal](../properties/pseudonormal.md) and the space is [$T_0$](../properties/t0.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Indistinguishability classes are singletons by the $T_0$ axiom.
The image of every singular simplex is compact and so has
[compact closure](pseudonormal-countable-classes-compact-closures.md).
Apply the [torsion criterion for local homotopy of paths](aspherical-refined-path-torsion.md). $\blacksquare$
