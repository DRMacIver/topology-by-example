---
name: Disjoint sums and productive Lindelöfness
kind: transfer
operator: sum
rule: iff-all
property: productively-lindelof
status: lean
lean: TopologyByExample.ProductivelyLindelof.sum_iff
---
## Statement

A [disjoint sum](../operators/sum.md) is [productively Lindelöf](../properties/productively-lindelof.md) if and only if
both summands are productively Lindelöf.

## Proof

The sum is covered by two [continuous images](productively-lindelof-countable-images.md),
one from each summand. Conversely each summand is a
[closed subspace](productively-lindelof-proper-preimages.md) of the sum. $\blacksquare$
