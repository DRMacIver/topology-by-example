---
name: Disjoint sums and Alster property
kind: transfer
operator: sum
rule: iff-all
property: alster
status: lean
lean: TopologyByExample.Alster.sum_iff
---
## Statement

A [disjoint sum](../operators/sum.md) is [Alster](../properties/alster.md) if and only if
both summands are Alster.

## Proof

The sum is covered by two [continuous images](alster-countable-images.md),
one from each summand. Conversely each summand is a
[closed subspace](alster-proper-preimages.md) of the sum. $\blacksquare$
