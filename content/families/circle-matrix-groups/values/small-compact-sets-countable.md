---
property: compact-sets-countable
value: true
when: [small]
status: lean
lean: TopologyByExample.Alpha.Torus.Input.compact_sets_countable
lean_proof: 'TopologyByExample.Alpha.Torus.Input.compact_sets_countable b.input h_small'
---
Suppose a compact set $C$ meets infinitely many fibres of the
second projection. Take a sequence meeting each fibre at most once.
Its closure is [countable](../../../theorems/circle-matrix-countable-closure.md), and is compact
since $C$ is closed. Thus the sequence has a
[convergent subsequence](../../../theorems/compact-countable-implies-sequentially-compact.md).
This is impossible since a convergent sequence eventually lies
in [a single fibre](../../../theorems/circle-matrix-sequential-copies.md).

Consequently $C$ lies in the union of finitely many fibres, each
homeomorphic to the countable group $G$. $\blacksquare$
