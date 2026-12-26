---
property: locally-connected
value: false
when: [not-locally-connected]
status: lean
lean: TopologyByExample.AttachedCone.locallyConnectedSpace_iff
lean_proof: "mt TopologyByExample.AttachedCone.locallyConnectedSpace_iff.mp h_not_locally_connected"
---
Local connectedness of $A(X)$ would give local connectedness of the
[zero section](../../../theorems/attached-lines-locally-connected.md)
and hence of the [base of the cone](../../../theorems/uniform-cone-locally-connected-reflection.md). $\blacksquare$
