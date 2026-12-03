---
name: A disjoint sum of two spaces each of cardinality at most $2^{\mathfrak{c}}$
  also has cardinality at most $2^{\mathfrak{c}}$
kind: transfer
operator: sum
rule: all-implies
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.cardinalityAtMostTwoToContinuum_sum
lean_proof: TopologyByExample.cardinalityAtMostTwoToContinuum_sum h1 h2
---
## Statement

If $X$ and $Y$ each have [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md), then their disjoint sum $X \sqcup Y$ also has cardinality at most $2^{\mathfrak{c}}$.

## Proof

Writing $\kappa = 2^{\mathfrak{c}}$, we have $|X \sqcup Y| = |X| + |Y| \le \kappa + \kappa = \kappa$. $\blacksquare$
