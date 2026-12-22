---
value: false
status: lean
lean: TopologyByExample.Spaces.CompactBooleanHomeoSpace.not_locallyConnectedSpace
---
Each copy of each $R_n$ is open, and it is closed because it is compact and the space is [Hausdorff](t2.md). So a connected set that contains the point at infinity meets no copy of any $R_n$, and the component of the point at infinity is a singleton. This singleton is not open, since every neighbourhood of the point at infinity contains the copies of $R_n$ for all large $n$. But [components of a locally connected space are open](../../theorems/locally-connected-implies-open-components.md). $\blacksquare$
