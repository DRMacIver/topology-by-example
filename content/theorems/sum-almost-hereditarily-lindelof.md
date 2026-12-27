---
name: "Almost hereditary Lindelöfness of a disjoint sum"
kind: transfer
operator: sum
lean_universe: shared
rule: iff-all
property: almost-hereditarily-lindelof
status: lean
lean: TopologyByExample.AlmostHereditarilyLindelof.sum_iff
---
## Statement

A [disjoint sum](../operators/sum.md) is [almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md) if and only if both summands are.

## Proof

Each summand is [open](open-subspaces-almost-hereditarily-lindelof.md).
For the converse, restrict the given family to each summand and take
the union of the two countable selections of original sets. The
relative closures are contained in the closures of the original sets. $\blacksquare$
