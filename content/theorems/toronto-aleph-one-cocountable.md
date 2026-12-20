---
name: Nonempty open sets in Toronto spaces of cardinality $\aleph_1$ without isolated points
kind: general
concerns: {properties: [toronto, cardinality-aleph-one, has-isolated-point]}
status: lean
lean: TopologyByExample.TorontoCovers.cocountable
---
## Statement

Let $X$ be a [Toronto space](../properties/toronto.md) of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) without
[isolated points](../properties/has-isolated-point.md).
Every nonempty open subset of $X$ has countable complement.

## Proof

The complement is a proper closed set, so it has
[cardinality less than $|X|$](toronto-small-closed.md).
Every cardinal smaller than $\aleph_1$ is countable. $\blacksquare$
