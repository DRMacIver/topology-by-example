---
name: Periodic homeomorphisms force a finite partition
kind: implication
hypotheses: [partition-topology, torsion-homeomorphism-group]
conclusion: finitely-many-open-sets
status: lean
lean: TopologyByExample.PartitionTopologySpace.finite_opens_of_torsion
---
## Statement

If every homeomorphism of a [partition space](../properties/partition-topology.md)
[has finite order](../properties/torsion-homeomorphism-group.md), the space
has [finitely many open sets](../properties/finitely-many-open-sets.md).

## Proof

One can permute points within each block independently. An infinite block
would admit a shift on a countably infinite subset indexed by the integers.
Even if all blocks were finite, unbounded sizes would allow disjoint cycles
of unbounded length, one in each of a sequence of successively larger blocks.
Either permutation would have infinite order.

Thus there are only finitely many possible block sizes. Infinitely many
blocks of one size would again admit a shift, this time of whole blocks,
using bijections between successive blocks. Hence there are finitely many
blocks, and the open sets are their unions. $\blacksquare$
