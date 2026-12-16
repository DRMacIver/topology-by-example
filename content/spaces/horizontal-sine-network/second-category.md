---
value: false
status: lean
lean: TopologyByExample.HorizontalSineNetwork.meagre
lean_proof: "fun h ↦ h TopologyByExample.HorizontalSineNetwork.meagre"
---
Each compact copy of $K$ in the network has empty interior in $E$, since an open ball contains a nonconstant straight segment and [every path in $Z$ is constant](totally-path-disconnected.md). The horizontal line is also closed with empty interior. Together these countably many sets cover $Z$, which is dense in $E$ since it contains the network. Hence $Z$ is [meagre in itself](../../theorems/dense-subspace-of-meagre-set.md). $\blacksquare$
