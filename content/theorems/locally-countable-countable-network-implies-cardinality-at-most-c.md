---
name: "Counting points by a countable network and countable neighbourhoods"
kind: implication
hypotheses: [locally-countable, countable-network]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.FibreRecognition.network_bound
---
## Statement

A [locally countable](../properties/locally-countable.md) space with a
[countable network](../properties/countable-network.md) has
[cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

In fact the space is countable. Each point lies in a countable
neighbourhood, hence in a network member contained in that neighbourhood.
The countable members of the network therefore cover the space. $\blacksquare$
