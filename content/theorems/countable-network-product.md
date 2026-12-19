---
name: Countable networks in countable products
kind: general
concerns: {properties: [countable-network]}
status: lean
lean: TopologyByExample.CountableNetwork.pi
---
## Statement

A countable product of spaces with [countable networks](../properties/countable-network.md)
has a countable network.

## Proof

Choose a countable network in each factor. For each finite set of
coordinates, take the cylinders specifying membership in a network
element at each of these coordinates. This gives a countable family.
Given a point in a basic open set, refine each of its finitely many
restrictions by a network element containing the corresponding
coordinate of the point. The resulting cylinder contains the point
and lies inside the open set. $\blacksquare$
