---
name: A disjoint sum has countable spread iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: countable-spread
status: lean
lean: TopologyByExample.CountableSpread.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ has
[countable spread](../properties/countable-spread.md) if and only if
both $X$ and $Y$ have countable spread.

## Proof

Every discrete subspace of a summand is discrete in the sum.
Conversely, each discrete subspace of the sum splits into two
discrete subspaces, one in each summand. If both are countable then
so is their union. $\blacksquare$
