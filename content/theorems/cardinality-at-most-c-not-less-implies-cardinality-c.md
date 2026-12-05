---
name: Every space of cardinality at most $\mathfrak{c}$ and not smaller than $\mathfrak{c}$ has cardinality $\mathfrak{c}$
kind: implication
hypotheses:
- cardinality-at-most-c
- ~cardinality-less-than-c
conclusion: cardinality-c
status: lean
lean: TopologyByExample.CompactHausdorff.cardinalityContinuum_of_le_of_not_lt
---
## Statement

Every space of [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md) whose cardinality is not [smaller than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) has [cardinality $\mathfrak{c}$](../properties/cardinality-c.md).

## Proof

Since $|X| \le \mathfrak{c}$ and not $|X| < \mathfrak{c}$, antisymmetry gives $|X| = \mathfrak{c}$. $\blacksquare$
