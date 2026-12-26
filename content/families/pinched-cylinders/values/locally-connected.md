---
property: locally-connected
when: [locally-connected]
value: true
status: lean
lean: TopologyByExample.PinchedCylinder.locallyConnectedSpace
lean_proof: "TopologyByExample.PinchedCylinder.locallyConnectedSpace d"
---
For any open set in the quotient, the preimage of one of its components is a union of components of the preimage of the open set, since continuous images of connected sets are connected. This union is open by local connectedness of $X\times\mathbb R$. Thus the component is open by the quotient topology. $\blacksquare$
