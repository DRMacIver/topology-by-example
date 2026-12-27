---
name: "Disjoint sums with no infinite discrete subspace"
kind: transfer
operator: sum
rule: iff-all
property: no-infinite-discrete-subspace
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.sum_iff
---
## Statement

The sum $X\sqcup Y$ has [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
if and only if both summands have the property.

## Proof

A discrete subspace of either summand remains discrete in the sum.
Conversely, a discrete subspace of the sum intersects each summand in a
discrete subspace. If both intersections are finite, so is their union. $\blacksquare$
