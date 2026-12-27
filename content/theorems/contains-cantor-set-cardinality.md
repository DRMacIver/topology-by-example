---
name: A Cantor copy gives continuum many points
kind: implication
hypotheses: [contains-cantor-set]
conclusion: ~cardinality-less-than-c
status: lean
lean: TopologyByExample.ContainsCantorSet.not_small
---
## Statement

If $X$ [contains a Cantor set](../properties/contains-cantor-set.md), then $X$ has
[cardinality at least the continuum](../properties/cardinality-less-than-c.md).

## Proof

The binary sequences form a set of cardinality $2^{\aleph_0}$
and inject into $X$. $\blacksquare$
