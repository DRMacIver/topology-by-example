---
property: locally-connected
when: [not-locally-connected]
value: false
status: lean
lean: TopologyByExample.PinchedCylinder.not_locallyConnectedSpace
lean_proof: "TopologyByExample.PinchedCylinder.not_locallyConnectedSpace d h_not_locally_connected"
---
If $P(d)$ were locally connected, the [open part below height zero](../results/open-part.md) would be locally connected. Its projection onto $X$ is continuous, open and onto. Images of connected open neighbourhoods would then give connected open neighbourhoods in $X$ inside any prescribed neighbourhood, a contradiction. $\blacksquare$
