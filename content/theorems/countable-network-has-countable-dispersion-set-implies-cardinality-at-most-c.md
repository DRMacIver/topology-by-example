---
name: A cardinality bound from a countable network and a countable dispersion set
kind: implication
hypotheses: [countable-network, has-countable-dispersion-set]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.NetworkMultiplicity.network_dispersion
---
## Statement

A space with [a countable network](../properties/countable-network.md)
and [a countable dispersion set](../properties/has-countable-dispersion-set.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

Fix a countable network. Code each point by the subfamily
of members containing it. There are at most $\mathfrak c$ codes. Equal codes
give the same open neighbourhoods, since every open set is a union of
family members. Each code fibre therefore lies in a single class of
topologically indistinguishable points.

Each class has the indiscrete topology. Removing the countable
dispersion set leaves at most one point from each class, since a pair of
indistinguishable points is connected. Thus each class is countable.

Each code accounts for at most countably many points, so the bound
on the number of codes also bounds the size of the space. $\blacksquare$
