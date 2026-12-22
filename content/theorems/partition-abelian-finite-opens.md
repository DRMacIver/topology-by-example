---
name: Commuting homeomorphisms force a finite partition
kind: implication
hypotheses: [partition-topology, abelian-homeomorphism-group]
conclusion: finitely-many-open-sets
status: lean
lean: TopologyByExample.PartitionTopologySpace.finite_opens_of_abelian
---
## Statement

A [partition space](../properties/partition-topology.md) with
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has [finitely many open sets](../properties/finitely-many-open-sets.md).

## Proof

Three points in one block would give two noncommuting transpositions.
Thus each block has size one or two. Three blocks of the same size would
also give two noncommuting transpositions, now of whole blocks. To see
this, identify the three blocks with copies of the same set and permute
the copies, leaving the rest of the space fixed. It follows that there
are only finitely many blocks and hence finitely many unions of blocks.
$\blacksquare$
