---
name: An open extension of a space of cardinality at most $2^{\mathfrak{c}}$ also
  has cardinality at most $2^{\mathfrak{c}}$
kind: transfer
operator: open-extension
rule: all-implies
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.cardinalityAtMostTwoToContinuum_openExtension
lean_proof: TopologyByExample.cardinalityAtMostTwoToContinuum_openExtension h1
---
## Statement

The [open extension](../operators/open-extension.md) of a space of [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) also has cardinality at most $2^{\mathfrak{c}}$.

## Proof

The open extension adds a single point, so $|X^*| = |X| + 1 \le 2^{\mathfrak{c}} + 1 = 2^{\mathfrak{c}}$ because $2^{\mathfrak{c}}$ is infinite. $\blacksquare$
