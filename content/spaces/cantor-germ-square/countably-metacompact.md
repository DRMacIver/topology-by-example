---
value: true
status: lean
lean: TopologyByExample.BoundaryGerms.square_meta
---
## Proof

The ordinary square is compact and metrizable. The map
placing the extra labels on its boundary satisfies the
[common closure condition](../../theorems/common-closure-countable-intersections.md).
Indeed, this holds for the map to the ordinary Cantor set by
[simultaneous accumulation](../cantor-germ-remainder/results/simultaneous.md).
The subsequent embedding into the square has closed image, so
it preserves closures and their nonempty indexed intersections.

The result follows from
[countable metacompactness after duplication](../../theorems/compact-open-patch-duplication-countably-metacompact.md).
$\blacksquare$
