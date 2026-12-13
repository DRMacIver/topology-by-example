---
name: Countable powers and cardinality at most $2^{\mathfrak{c}}$
kind: transfer
operator: countable-power
rule: iff-all
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.GapTransfers.cardinalityAtMostTwoToContinuum_power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb{N}}$ has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ does.

## Proof

Constant sequences inject $X$ into $X^{\mathbb{N}}$, giving the forward direction. Conversely, $(2^{\mathfrak{c}})^{\aleph_0} = 2^{\mathfrak{c} \cdot \aleph_0} = 2^{\mathfrak{c}}$. $\blacksquare$
