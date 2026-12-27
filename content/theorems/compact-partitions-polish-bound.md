---
name: The size of an uncountable compact partition of a Polish space
kind: general
concerns: {properties: [polish, compact, countable], spaces: [baire-space]}
status: lean
lean: TopologyByExample.CompactPartitions.lower_bound
---
## Statement

If a [Polish space](../properties/polish.md) is partitioned into
uncountably many [compact](../properties/compact.md) sets, then
the number of parts is at least the
[compact partition number](compact-partition-number.md).

## Proof

Take a [copy of Baire space](compact-partitions-baire-subspace.md)
meeting each part in a compact set. Its nonempty intersections with
the parts form a compact partition of Baire space with at most as many
parts as the original one. $\blacksquare$
