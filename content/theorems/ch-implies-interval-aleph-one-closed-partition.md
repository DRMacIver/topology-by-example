---
name: 'The continuum hypothesis implies that $[0,1]$ is a union of $\aleph_1$ disjoint nonempty closed sets'
kind: general
status: lean
lean: TopologyByExample.intervalAlephOnePartition_of_ch
axiom_implication:
  hypothesis: ch
  conclusion: interval-aleph-one-closed-partition
---
## Statement

The [continuum hypothesis](../axioms/ch.md) implies that [$[0,1]$ is a union of $\aleph_1$ disjoint nonempty closed
sets](../axioms/interval-aleph-one-closed-partition.md).

## Proof

The one-point subsets of $[0, 1]$ are closed, pairwise disjoint and cover $[0, 1]$, and there are $\mathfrak c = \aleph_1$ of
them. $\blacksquare$
