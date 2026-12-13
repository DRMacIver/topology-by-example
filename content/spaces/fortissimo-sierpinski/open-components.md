---
value: false
status: lean
lean: TopologyByExample.FortissimoSierpinski.not_open_components
lean_proof: "fun h ↦ TopologyByExample.FortissimoSierpinski.not_open_components (TopologyByExample.LocalHomotopy.components_iff.mp h)"
---
The component of $p$ misses every point of $\omega_1$ since each of
those points forms a clopen singleton. But every neighbourhood of $p$
contains all but countably many of them. Thus the component of $p$ is
not open. $\blacksquare$
