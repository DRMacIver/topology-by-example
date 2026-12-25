---
value: true
status: lean
lean: TopologyByExample.BridgedRealLines.HugeBridgedRealLines.pathConnectedSpace
lean_proof: "TopologyByExample.pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace.mpr (Or.inr TopologyByExample.BridgedRealLines.HugeBridgedRealLines.pathConnectedSpace)"
---
Each real line is path-connected, each bridge $b$ with left endpoint $(i_1, a_1)$ and right endpoint $(i_2, a_2)$ connects by a path to $(i_1, a_1 - 1)$ on the left and $(i_2, a_2 + 1)$ on the right (hence along the real lines to both endpoints), and the bridges joining $(i_0, 0)$ to $(i, 1)$ connect every line and bridge to $(i_0, 0)$. $\blacksquare$
