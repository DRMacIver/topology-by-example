---
name: A one-point compactification of a space of cardinality at most $2^{\mathfrak{c}}$ also
  has cardinality at most $2^{\mathfrak{c}}$
kind: transfer
operator: one-point-compactification
rule: all-implies
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.cardinalityAtMostTwoToContinuum_onePoint
lean_proof: TopologyByExample.cardinalityAtMostTwoToContinuum_onePoint h1
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) of a space of [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) also has cardinality at most $2^{\mathfrak{c}}$.

## Proof

The one-point compactification adds a single point, so $|X^*| = |X| + 1 \le 2^{\mathfrak{c}} + 1 = 2^{\mathfrak{c}}$ because $2^{\mathfrak{c}}$ is infinite. $\blacksquare$
