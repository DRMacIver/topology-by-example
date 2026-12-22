---
name: 'A copy of $\beta\mathbb N$ in an open extension misses the new point'
kind: transfer
operator: open-extension
clauses: [[~result.contains-beta-nat, arg1.contains-beta-nat]]
status: lean
lean: TopologyByExample.OpenExtension.betaNat_base
---
## Statement

If the [open extension](../operators/open-extension.md) of $X$
[contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md),
then so does $X$.

## Proof

In any subspace containing the new point, the only neighbourhood of that
point is the whole subspace. Such a subspace can be Hausdorff only when
it is a singleton. Thus a copy of $\beta\mathbb N$ lies entirely in $X$,
which has its original topology as a subspace. $\blacksquare$
