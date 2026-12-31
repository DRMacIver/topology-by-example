---
name: Ramsey selection in the circle matrix group
order: 1
status: lean
lean: TopologyByExample.Alpha.Torus.Base.selection
---
## Statement

Every [circle matrix group](../index.md) has the
[Ramsey property](../../../theorems/bisequential-ramsey.md).

## Proof

The input group $G$ is Ramsey by hypothesis. The
[fibres of the second projection](../../../theorems/circle-matrix-sequential-copies.md)
cover $H$ by sequentially open copies of $G$. Hence
[Ramsey selection transfers](../../../theorems/ramsey-sequentially-open-copies.md)
to $H$. $\blacksquare$
