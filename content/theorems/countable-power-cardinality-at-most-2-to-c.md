---
name: A countable power of a space of cardinality at most $2^{\mathfrak{c}}$ also
  has cardinality at most $2^{\mathfrak{c}}$
kind: transfer
operator: countable-power
rule: all-implies
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.cardinalityAtMostTwoToContinuum_power
lean_proof: TopologyByExample.cardinalityAtMostTwoToContinuum_power h1
---
## Statement

The countable power $X^{\mathbb{N}}$ of a space $X$ of [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) also has cardinality at most $2^{\mathfrak{c}}$.

## Proof

If $|X| \le 2^{\mathfrak{c}}$, then $|X^{\mathbb{N}}| = |X|^{\aleph_0} \le (2^{\mathfrak{c}})^{\aleph_0} = 2^{\mathfrak{c} \cdot \aleph_0} = 2^{\mathfrak{c}}$. $\blacksquare$
