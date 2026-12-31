---
property: countable-tightness
value: false
status: lean
lean: TopologyByExample.Alpha.Torus.Input.not_countably_tight
lean_proof: 'TopologyByExample.Alpha.Torus.Input.not_countably_tight (TopologyByExample.Alpha.Torus.Branch.input h)'
---
Every basic neighbourhood of zero contains a row. Given countably
many rows, choose a column $j$ whose second component takes value
$1/2$ on each of them. This is possible by
[fullness and symmetry](../../../theorems/circle-matrix-connected-rows.md).
Their closure is contained in
the corresponding closed coordinate slice and misses zero. $\blacksquare$
