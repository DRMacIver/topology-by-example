---
value: true
status: lean
lean: TopologyByExample.BridgedRealLines.HugeBridgedRealLines.pathConnectedSpace
lean_proof: "TopologyByExample.pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace.mpr (Or.inr TopologyByExample.BridgedRealLines.HugeBridgedRealLines.pathConnectedSpace)"
---
For a bridge $b$ from $(i_1,a_1)$ to $(i_2,a_2)$ take two paths on
$[0,1]$ starting at $b$. For $t>0$ give them the respective values
$(i_1,a_1-t)$ and $(i_2,a_2+t)$. Every neighbourhood of $b$ contains
the two required one-sided intervals, so both paths are continuous at $0$.
Thus $b$ belongs to the path component of each of the two lines. Each line
is path-connected and the bridges from $(i_0,0)$ to $(i,1)$ join every
line to the same component. $\blacksquare$
