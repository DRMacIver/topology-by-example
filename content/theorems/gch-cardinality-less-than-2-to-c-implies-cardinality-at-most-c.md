---
name: Under GCH, every space of cardinality less than $2^{\mathfrak{c}}$ has cardinality at most $\mathfrak{c}$
kind: implication
hypotheses: [cardinality-less-than-2-to-c]
conclusion: cardinality-at-most-c
axioms: [gch]
status: lean
lean: TopologyByExample.HighLeverage.gch_cardinalityLessThanTwoToContinuum_implies_cardinalityAtMostContinuum
---
## Statement

Assume the [generalized continuum hypothesis](../axioms/gch.md). Every space of [cardinality less than $2^{\mathfrak{c}}$](../properties/cardinality-less-than-2-to-c.md) has [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md).

## Proof

Since $\mathfrak{c}$ is an infinite cardinal, the generalized continuum hypothesis gives $2^{\mathfrak{c}} = \mathfrak{c}^+$. Any set $X$ with $|X| < 2^{\mathfrak{c}} = \mathfrak{c}^+$ therefore satisfies $|X| \le \mathfrak{c}$. $\blacksquare$
