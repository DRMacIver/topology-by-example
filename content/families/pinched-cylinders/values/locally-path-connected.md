---
property: locally-path-connected
when: [locally-path-connected]
value: true
status: lean
lean: TopologyByExample.PinchedCylinder.locallyPathConnectedSpace
lean_proof: "TopologyByExample.PinchedCylinder.locallyPathConnectedSpace d"
---
The cylinder $X\times\mathbb R$ is locally path connected. For each open subset of $P(d)$, the preimage of each of its path components is a union of path components of the open preimage, since continuous maps preserve paths. This union is open in the cylinder. Thus every path component of every open subset of $P(d)$ is open by the quotient topology. $\blacksquare$
