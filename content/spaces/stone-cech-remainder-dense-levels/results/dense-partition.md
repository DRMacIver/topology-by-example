---
name: A dense partition with a large first level
status: lean
lean: TopologyByExample.RemainderLevels.partition
---
## Statement

There is a partition $(D_n)_{n\in\mathbb N}$ of $\mathbb N^*$ into
dense sets with $|D_0|>\mathfrak c$.

## Proof

The remainder is [compact](../../stone-cech-remainder/compact.md),
[Hausdorff](../../stone-cech-remainder/t2.md) and
[has no isolated points](../../stone-cech-remainder/has-isolated-point.md).
It therefore has [countably many pairwise disjoint dense sets](../../../theorems/locally-compact-hausdorff-crowded-imply-omega-resolvable.md).
Add all remaining points to one of these sets.
Since the whole remainder has
[cardinality $2^{\mathfrak c}$](../../stone-cech-remainder/results/cardinality.md),
some member of the partition must have cardinality larger than
$\mathfrak c$. Take that member as $D_0$. $\blacksquare$
