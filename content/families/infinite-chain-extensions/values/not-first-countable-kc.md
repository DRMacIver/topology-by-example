---
property: first-countable
value: false
when: [kc]
status: lean
lean: TopologyByExample.InfiniteChain.not_firstCountable_of_kc
lean_proof: 'TopologyByExample.InfiniteChain.not_firstCountable_of_kc o'
---
If $E$ were first countable, so would the [subspace](../results/kernel.md)
$Z$ be. It has [unique sequential limits](../../../theorems/kc-implies-unique-sequential-limits.md)
and would then be [Hausdorff](../../../theorems/first-countable-unique-sequential-limits-implies-t2.md),
[impossible](../../../theorems/hyperconnected-t2-implies-subsingleton.md)
for a hyperconnected space with at least two points. $\blacksquare$
