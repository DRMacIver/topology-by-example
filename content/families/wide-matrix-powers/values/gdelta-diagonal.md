---
property: gdelta-diagonal
value: true
when: [prepared, countable]
status: lean
lean: TopologyByExample.PowerRows.Prepared.diagonal
lean_proof: "TopologyByExample.PowerRows.Prepared.diagonal h_prepared A"
---
The square is again a countable power, hence
[hereditarily Lindelöf](hereditarily-lindelof.md). It is regular as a
subspace of a product of discrete spaces, so
[perfectly normal](../../../theorems/regular-hereditarily-lindelof-implies-perfectly-normal.md).
The diagonal is closed by [Hausdorffness](t2.md), hence
[a $G_\delta$](../../../theorems/perfectly-normal-implies-gdelta-space.md). $\blacksquare$
