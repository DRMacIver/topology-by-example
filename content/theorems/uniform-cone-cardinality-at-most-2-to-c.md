---
name: Uniform cones and cardinality at most $2^{\mathfrak{c}}$
kind: transfer
operator: uniform-cone
rule: iff-all
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.GapTransfers.cardinalityAtMostTwoToContinuum_uniformCone_iff
---
## Statement

The [uniform cone](../operators/uniform-cone.md) over $X$ has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ does.

## Proof

The base $X$ embeds into the uniform cone, while the cone's underlying set has cardinality $1 + |X| \cdot \mathfrak{c} \le 2^{\mathfrak{c}}$ whenever $|X| \le 2^{\mathfrak{c}}$. $\blacksquare$
