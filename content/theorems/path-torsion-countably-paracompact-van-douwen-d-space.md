---
name: Local path connectedness, the D-space property with countable paracompactness and torsion
kind: implication
hypotheses: [locally-path-connected, semilocally-simply-connected, finite-dimensional, aspherical, countably-paracompact, van-douwen-d-space]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree
  h2
  (fun _ s ↦ TopologyByExample.CountablyParacompactSpace.compactClosure_of_dSpace h6 (isCompact_range s.continuous))
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md),
[locally path connected](../properties/locally-path-connected.md) and
[semilocally simply connected](../properties/semilocally-simply-connected.md).
Suppose also that $X$ is
[countably paracompact](../properties/countably-paracompact.md) and
[a D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).
Then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

In a countably paracompact space every compact set has
[countably compact closure](countably-paracompact-compact-closure-countably-compact.md).
Every countably compact closed subspace $F$ is compact here.
Choose for each of its points an ambient open set inducing a member of
a given open cover, and assign $X\setminus F$ elsewhere. The closed
discrete kernel meets $F$ in a closed discrete subspace of a countably
compact space, hence in a finite set. The assigned sets at these
finitely many points cover $F$.
In particular every singular simplex has image with compact closure.
Apply the [locally path connected case](aspherical-compact-simplex-closures-torsion.md). $\blacksquare$
