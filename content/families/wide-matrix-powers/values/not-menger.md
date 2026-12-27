---
property: menger
value: false
when: [infinite]
status: lean
lean: TopologyByExample.PowerRows.not_menger
lean_proof: "TopologyByExample.PowerRows.not_menger m A"
---
An infinite power retracts onto a countably infinite power. Take
a countably infinite set of factors and repeat its first coordinate
elsewhere to obtain a section of the projection. Menger passes to
this image by pulling back open covers. But
[a Menger countable power has compact factor](../../../theorems/countable-power-menger-implies-compact.md),
whereas [the row space is not compact](../results/noncompact.md). $\blacksquare$
