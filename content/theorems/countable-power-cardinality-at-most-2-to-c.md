---
name: A countable power has cardinality at most $2^{\mathfrak{c}}$ iff the original space does
kind: transfer
operator: countable-power
rule: iff-all
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.CoreCardinalityTransfers.cardinalityAtMostTwoToContinuum_power_iff
---
## Statement

The countable power $X^{\mathbb{N}}$ of a space $X$ has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ has cardinality at most $2^{\mathfrak{c}}$.

## Proof

If $|X| \le 2^{\mathfrak{c}}$, then $|X^{\mathbb{N}}| = |X|^{\aleph_0} \le (2^{\mathfrak{c}})^{\aleph_0} = 2^{\mathfrak{c} \cdot \aleph_0} = 2^{\mathfrak{c}}$. Conversely, sending each $x \in X$ to the constant sequence at $x$ embeds $X$ injectively into $X^{\mathbb{N}}$, so $|X| \le |X^{\mathbb{N}}|$. $\blacksquare$
