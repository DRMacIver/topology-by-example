---
property: compact-sets-countable
value: true
status: lean
lean: TopologyByExample.Alpha.Torus.Input.compact_sets_countable
lean_proof: 'TopologyByExample.Alpha.Torus.Input.compact_sets_countable (TopologyByExample.Alpha.Torus.Branch.input h) (TopologyByExample.Alpha.Torus.Branch.countable h)'
---
If a compact set met infinitely many fibres of the second projection,
choose a sequence in that set visiting distinct fibres. Its closure
is compact, since the ambient space is Hausdorff, and
[countable](../../../theorems/circle-matrix-countable-closure.md).
Consequently some subsequence
[converges](../../../theorems/compact-countable-implies-sequentially-compact.md).
This contradicts [sequential openness of the fibres](../../../theorems/circle-matrix-sequential-copies.md).

Thus each compact set is contained in finitely many copies of the
countable space $X$. $\blacksquare$
