---
name: Semilocal contractibility, submetacompactness with countable paracompactness and torsion
kind: implication
hypotheses: [semilocally-contractible, finite-dimensional, aspherical, countably-paracompact, submetacompact]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
  (TopologyByExample.CWComplexes.SemilocallySimple.of_semiContractible h1)
  (fun _ s ↦ TopologyByExample.CountablyParacompactSpace.compactClosure_of_submeta (isCompact_range s.continuous))
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[semilocally contractible](../properties/semilocally-contractible.md).
Suppose also that $X$ is
[countably paracompact](../properties/countably-paracompact.md) and
[submetacompact](../properties/submetacompact.md).
Then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

In a countably paracompact space every compact set has
[countably compact closure](countably-paracompact-compact-closure-countably-compact.md).
The closure inherits submetacompactness as a closed subspace,
so it is [compact](countably-compact-submetacompact-implies-compact.md).
In particular every singular simplex has image with compact closure.
Apply the [path refinement criterion](aspherical-refined-path-torsion.md). $\blacksquare$
