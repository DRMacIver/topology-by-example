---
value: true
status: lean
lean: TopologyByExample.LineBridges.Rows.closed_retracts
lean_proof: TopologyByExample.LineBridges.Rows.closed_retracts (TopologyByExample.LineBridges.Pattern.rows TopologyByExample.LineBridges.Example.periodic) (TopologyByExample.LineBridges.Pattern.dense_row TopologyByExample.LineBridges.Example.periodic)
---
## Proof

Every row of marks is dense in the old space, so
[every proper retract is a singleton](../../theorems/line-bridges-retracts.md).
The space is [$T_1$](semi-hausdorff.md), hence those retracts
are closed. $\blacksquare$
