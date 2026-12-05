---
name: Every space of cardinality at most $\mathfrak{c}$ has cardinality at most $2^{\mathfrak{c}}$
kind: implication
hypotheses:
- cardinality-at-most-c
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_le_two_to_c
---
## Statement

Every space of [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md) has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

By Cantor's theorem $\mathfrak{c} < 2^{\mathfrak{c}}$, so $|X| \le \mathfrak{c} \le 2^{\mathfrak{c}}$. $\blacksquare$
