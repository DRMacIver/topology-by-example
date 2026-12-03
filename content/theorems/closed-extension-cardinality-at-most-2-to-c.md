---
name: A closed extension of a space of cardinality at most $2^{\mathfrak{c}}$ also
  has cardinality at most $2^{\mathfrak{c}}$
kind: transfer
operator: closed-extension
rule: all-implies
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.cardinalityAtMostTwoToContinuum_closedExtension
lean_proof: TopologyByExample.cardinalityAtMostTwoToContinuum_closedExtension h1
---
## Statement

The [closed extension](../operators/closed-extension.md) of a space of [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) also has cardinality at most $2^{\mathfrak{c}}$.

## Proof

The closed extension adjoins one point, so $|X^+| = |X| + 1$. Since $2^{\mathfrak{c}}$ is infinite, $|X| \le 2^{\mathfrak{c}}$ implies $|X| + 1 \le 2^{\mathfrak{c}} + 1 = 2^{\mathfrak{c}}$. $\blacksquare$
