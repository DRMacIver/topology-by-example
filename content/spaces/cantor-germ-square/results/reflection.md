---
name: Hausdorff reflection onto the closed square
status: lean
lean: TopologyByExample.BoundaryGerms.reflection
---
## Statement

Every continuous map from the enlarged square to a Hausdorff
space factors uniquely through $\pi$ by a continuous map.

## Proof

The complement of $C$ is dense in $M$, so the
[Hausdorff reflection theorem for duplication](../../../theorems/compact-open-patch-duplication-reflection.md)
applies. In particular the factor is obtained by restricting to
the [ordinary square](dense-square.md). $\blacksquare$
