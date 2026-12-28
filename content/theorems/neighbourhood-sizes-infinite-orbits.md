---
name: Distinguishing orbits by neighbourhood sizes
kind: general
concerns:
  properties: [finitely-many-orbits]
status: lean
lean: TopologyByExample.NeighbourhoodSize.infinite_orbits
---
## Statement

Suppose that for $n\in\mathbb N$ there are points $x_n$ at
which the least cardinalities of open neighbourhoods are
pairwise distinct. Then the space has infinitely many
[homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

A homeomorphism is an open embedding, so it
[preserves](neighbourhood-size-open-embedding.md) the least
cardinality of an open neighbourhood. Thus the $x_n$ belong
to pairwise distinct orbits. $\blacksquare$
