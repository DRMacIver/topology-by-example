---
name: Local path connectedness, meta-Lindelöf refinements and torsion in dimension at most one
kind: implication
hypotheses: [locally-path-connected, semilocally-simply-connected, dim-at-most-one, countably-paracompact, meta-lindelof]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_dimOne
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_dimOne
  h2
  (fun _ s ↦ TopologyByExample.CountablyParacompactSpace.compactClosure_of_meta (isCompact_range s.continuous))
---
## Statement

Let $X$ have [covering dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [locally path connected](../properties/locally-path-connected.md) and
[semilocally simply connected](../properties/semilocally-simply-connected.md).
If $X$ is [countably paracompact](../properties/countably-paracompact.md) and
[meta-Lindelöf](../properties/meta-lindelof.md),
then its [fundamental group is torsion-free](../properties/torsion-free-fundamental-group.md)
at every basepoint.

## Proof

Each singular simplex has compact image. By countable paracompactness
its [closure is countably compact](countably-paracompact-compact-closure-countably-compact.md).
The closed subspace inherits meta-Lindelöfness and so is
[compact](countably-compact-meta-lindelof-implies-compact.md).

Apply the [based loop criterion](dimension-one-based-loop-torsion.md). $\blacksquare$
