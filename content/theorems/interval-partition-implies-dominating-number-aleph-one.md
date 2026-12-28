---
name: A partition of the interval into $\aleph_1$ closed sets implies $\mathfrak d=\aleph_1$
kind: general
status: lean
lean: TopologyByExample.IntervalAlephOnePartition.dominatingNumber_eq_aleph_one
axiom_implication:
  hypothesis: interval-aleph-one-closed-partition
  conclusion: dominating-number-aleph-one
---
## Statement

If [$[0,1]$ admits a partition into $\aleph_1$ nonempty closed sets](../axioms/interval-aleph-one-closed-partition.md),
then the [dominating number is $\aleph_1$](../axioms/dominating-number-aleph-one.md).

## Proof

Such a partition forces the
[compact partition number to be $\aleph_1$](compact-partition-number-aleph-one.md).
This number is [at least $\mathfrak d$](compact-partition-number.md),
and [the dominating number is uncountable](bounding-dominating-splitting-numbers.md).
$\blacksquare$
