---
name: Every space of cardinality $\mathfrak{c}$ has cardinality at most $\mathfrak{c}$
kind: implication
hypotheses:
- cardinality-c
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.CompactHausdorff.cardinalityContinuum_le
---
## Statement

Every space of [cardinality $\mathfrak{c}$](../properties/cardinality-c.md) has [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md).

## Proof

Equality $|X| = \mathfrak{c}$ implies $|X| \le \mathfrak{c}$. $\blacksquare$
