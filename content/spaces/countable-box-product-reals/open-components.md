---
value: false
status: lean
lean: TopologyByExample.BoxRealPower.not_open_components
lean_proof: "fun h ↦ TopologyByExample.BoxRealPower.not_open_components (TopologyByExample.LocalHomotopy.components_iff.mp h)"
---
The [separation argument with a rescaled box](locally-connected.md)
shows that every neighbourhood of the zero sequence meets the complement
of its component. Thus that component is not open. $\blacksquare$
