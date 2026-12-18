---
name: A cardinality bound from a countable network and an abelian homeomorphism group
kind: implication
hypotheses: [countable-network, abelian-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.NetworkMultiplicity.network_abelian
---
## Statement

A space with [a countable network](../properties/countable-network.md)
and [an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

Fix a countable network. Code each point by the subfamily
of members containing it. There are at most $\mathfrak c$ codes. Equal codes
give the same open neighbourhoods, since every open set is a union of
family members. Each code fibre therefore lies in a single class of
topologically indistinguishable points.

All permutations within one class extend by the identity to
homeomorphisms, since they preserve every open set. Three distinct points
in one class would give two noncommuting transpositions. Each class thus
has at most two points.

Each code accounts for at most countably many points, so the bound
on the number of codes also bounds the size of the space. $\blacksquare$
