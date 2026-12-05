---
name: Every space of cardinality smaller than $\mathfrak{c}$ has cardinality at most $\mathfrak{c}$
kind: implication
hypotheses:
- cardinality-less-than-c
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.CompactHausdorff.cardinalityLessThanContinuum_le
---
## Statement

Every space of [cardinality smaller than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) has [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md).

## Proof

Strict inequality $|X| < \mathfrak{c}$ implies $|X| \le \mathfrak{c}$. $\blacksquare$
