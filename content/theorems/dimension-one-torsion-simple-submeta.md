---
name: Simply connected neighbourhoods, submetacompactness and torsion in dimension at most one
kind: implication
hypotheses: [weakly-locally-simply-connected, dim-at-most-one, countably-paracompact, submetacompact]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_dimOne_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_dimOne_of_paths
  (TopologyByExample.CWComplexes.SemilocallySimple.of_weak h1)
  (fun _ s ↦ TopologyByExample.CountablyParacompactSpace.compactClosure_of_submeta (isCompact_range s.continuous))
---
## Statement

Let $X$ have [covering dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [weakly locally simply connected](../properties/weakly-locally-simply-connected.md).
If $X$ is [countably paracompact](../properties/countably-paracompact.md) and
[submetacompact](../properties/submetacompact.md),
then its [fundamental group is torsion-free](../properties/torsion-free-fundamental-group.md)
at every basepoint.

## Proof

Each singular simplex has compact image. By countable paracompactness
its [closure is countably compact](countably-paracompact-compact-closure-countably-compact.md).
The closed subspace inherits submetacompactness and so is
[compact](countably-compact-submetacompact-implies-compact.md).

Inside a simply connected neighbourhood, any two paths with the
same endpoints are homotopic relative to them. This remains true
for paths inside the interior, with the homotopy taken in $X$.
Apply the [path criterion](dimension-one-refined-path-torsion.md). $\blacksquare$
