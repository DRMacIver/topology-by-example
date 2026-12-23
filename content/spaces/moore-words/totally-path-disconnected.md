---
value: true
status: lean
lean: TopologyByExample.BlockWords.Block.totallyPathDisconnectedSpace
lean_proof: "TopologyByExample.BlockWords.Block.totallyPathDisconnectedSpace _"
---
The points $d_i$ are isolated and closed, so a path that passes through some $d_i$ is constant. All other paths lie in the set $W$ of finite words. By the [theorem on the connectedness of the finite words](../../theorems/block-words-connected.md), $W$ is connected and the empty word is a dispersion point of $W$. So $W$ is [biconnected](../../theorems/dispersion-point-implies-biconnected.md), and [Hausdorff biconnected spaces are totally path disconnected](../../theorems/biconnected-t2-implies-totally-path-disconnected.md). $\blacksquare$
