---
name: Connected sets and small closed partitions of compact Polish spaces
kind: general
concerns:
  properties: [polish, compact, connected]
status: lean
lean: TopologyByExample.SmallPartitions.subsingleton_of_lt
---
## Statement

Suppose a compact [Polish space](../properties/polish.md) is partitioned
into fewer closed sets than the
[compact partition number](compact-partition-number.md).
Then any [compact](../properties/compact.md)
[connected](../properties/connected.md) subset meets at most one piece.

## Proof

The pieces are compact. If uncountably many were nonempty, the
[lower bound on compact partitions](compact-partitions-polish-bound.md)
would contradict the size assumption. Thus
[Sierpiński's theorem](sierpinski-theorem.md) applies after discarding
empty pieces. $\blacksquare$
