---
name: Local path connectedness, submetacompactness and torsion in dimension at most one
kind: implication
hypotheses: [locally-path-connected, semilocally-simply-connected, dim-at-most-one, countably-paracompact, submetacompact]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_dimOne
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_dimOne
  h2
  (fun _ s ↦ TopologyByExample.CountablyParacompactSpace.compactClosure_of_submeta (isCompact_range s.continuous))
---
## Statement

Let $X$ have [covering dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [locally path connected](../properties/locally-path-connected.md) and
[semilocally simply connected](../properties/semilocally-simply-connected.md).
If $X$ is [countably paracompact](../properties/countably-paracompact.md) and
[submetacompact](../properties/submetacompact.md),
then its [fundamental group is torsion-free](../properties/torsion-free-fundamental-group.md)
at every basepoint.

## Proof

Each singular simplex has compact image. By countable paracompactness
its [closure is countably compact](countably-paracompact-compact-closure-countably-compact.md).
The closed subspace inherits submetacompactness and so is
[compact](countably-compact-submetacompact-implies-compact.md).

Apply the [based loop criterion](dimension-one-based-loop-torsion.md). $\blacksquare$
