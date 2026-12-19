---
name: Local path connectedness, meta-Lindelöfness with countable paracompactness and torsion
kind: implication
hypotheses: [locally-path-connected, semilocally-simply-connected, finite-dimensional, aspherical, countably-paracompact, meta-lindelof]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree
  h2
  (fun _ s ↦ TopologyByExample.CountablyParacompactSpace.compactClosure_of_meta (isCompact_range s.continuous))
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md),
[locally path connected](../properties/locally-path-connected.md) and
[semilocally simply connected](../properties/semilocally-simply-connected.md).
Suppose also that $X$ is
[countably paracompact](../properties/countably-paracompact.md) and
[meta-Lindelöf](../properties/meta-lindelof.md).
Then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

In a countably paracompact space every compact set has
[countably compact closure](countably-paracompact-compact-closure-countably-compact.md).
The closure inherits meta-Lindelöfness as a closed subspace,
so it is [compact](countably-compact-meta-lindelof-implies-compact.md).
In particular every singular simplex has image with compact closure.
Apply the [locally path connected case](aspherical-compact-simplex-closures-torsion.md). $\blacksquare$
