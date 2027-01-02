---
value: true
status: lean
lean: TopologyByExample.DoubleOriginPlane.quasiPolishSpace
---
Cover the plane by the punctured ordinary plane and the two open sets
consisting of one origin and its corresponding open half-plane.
Projection identifies each piece with a $G_\delta$ subset of the ordinary
plane. Indeed each half-plane with the origin added is the union of an
open set and a closed singleton, both $G_\delta$ in the plane.

The ordinary plane is completely metrizable, so it admits a
[convergent strategy](../../theorems/completely-quasi-metrizable-implies-convergently-strongly-choquet.md).
Each piece [inherits one](../../theorems/convergent-choquet-subspaces.md).
Restrict the first move to a piece containing its mark and play there
from then on. The space is second countable and Hausdorff, so the
[game characterisation](../../theorems/second-countable-t0-convergently-strongly-choquet-implies-quasi-polish.md)
applies. $\blacksquare$
