---
value: true
status: lean
lean: TopologyByExample.FortissimoGraph.pathConnected
lean_proof: TopologyByExample.pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace.mpr (Or.inr TopologyByExample.FortissimoGraph.pathConnected)
---
## Proof

Apply the [path construction in a star](locally-path-connected.md)
to the star of the whole vertex set. $\blacksquare$
