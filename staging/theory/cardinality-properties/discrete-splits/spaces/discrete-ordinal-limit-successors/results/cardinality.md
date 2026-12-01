---
name: Cardinality of the ordinal subspace
status: lean
lean: TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_cardinal
order: 1
---
## Statement

The subspace $L$ of successors of nonzero countable limit ordinals has cardinality $\aleph_1$.

## Proof

For every $\beta<\omega_1$, the ordinal $\beta+\omega$ is a nonzero countable limit ordinal greater than $\beta$. Its successor belongs to $L$ and is greater than $\beta$, so $L$ is unbounded in $\omega_1$. Since [every countable subset of $\omega_1$ is bounded](../../omega-one/results/countable-sets-bounded.md), $L$ is uncountable. On the other hand $L\subseteq\omega_1$, so its cardinality is exactly $\aleph_1$. $\blacksquare$
