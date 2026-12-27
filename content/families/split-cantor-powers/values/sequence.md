---
property: has-nontrivial-convergent-sequence
value: true
status: lean
lean: TopologyByExample.SplitPower.SplitSet.sequence
lean_proof: 'TopologyByExample.SplitPower.SplitSet.sequence A I'
---
In one factor every neighbourhood is infinite by the
[existence of copies](../results/copies.md). At any point use
[first countability](first-countable.md) to obtain an
[injective sequence converging to it](../../../theorems/countable-character-infinite-neighbourhoods-convergent-sequence.md).
Replace each term and the limit by the corresponding constant
tuple. Since $I$ is nonempty the new terms remain distinct. $\blacksquare$
