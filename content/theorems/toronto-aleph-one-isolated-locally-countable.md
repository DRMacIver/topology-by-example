---
name: Toronto spaces of cardinality $\aleph_1$ with an isolated point are locally countable
kind: implication
hypotheses: [toronto, cardinality-aleph-one, has-isolated-point]
conclusion: locally-countable
status: lean
lean: TopologyByExample.TorontoCovers.locallyCountable
---
## Statement

Every [Toronto space](../properties/toronto.md) of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) with an
[isolated point](../properties/has-isolated-point.md) is
[locally countable](../properties/locally-countable.md).

## Proof

Every point has an [open neighbourhood of smaller cardinality](toronto-isolated-small-neighbourhoods.md)
than the whole space. Such a neighbourhood is countable because $\aleph_1$
is the least uncountable cardinal. $\blacksquare$
