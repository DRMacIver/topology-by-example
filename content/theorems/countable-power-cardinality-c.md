---
name: Countable powers preserve continuum cardinality
kind: transfer
operator: countable-power
rule: all-implies
property: cardinality-c
status: lean
lean: TopologyByExample.PowerCardinalities.power
lean_proof: TopologyByExample.PowerCardinalities.power h1
---
## Statement

The countable power $X^{\mathbb{N}}$ of a space $X$ of [cardinality $\mathfrak{c}$](../properties/cardinality-c.md) also has cardinality $\mathfrak{c}$.

## Proof

If $|X| = \mathfrak{c}$, then $|X^{\mathbb{N}}| = \mathfrak{c}^{\aleph_0} = (2^{\aleph_0})^{\aleph_0} = 2^{\aleph_0 \cdot \aleph_0} = 2^{\aleph_0} = \mathfrak{c}$. $\blacksquare$
