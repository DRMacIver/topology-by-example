---
name: Isolated points in the connector extension
kind: transfer
operator: connector-extension
clauses:
  - [result.has-isolated-point]
  - [result.countable-pi-character]
  - [result.baire]
status: lean
lean: TopologyByExample.ConnectorExtension.baire
lean_proof: >-
  ⟨TopologyByExample.ConnectorExtension.isolated,
   TopologyByExample.ConnectorExtension.piCharacter,
   TopologyByExample.ConnectorExtension.baire⟩
---
## Statement

Every [connector extension](../operators/connector-extension.md) has
[isolated points](../properties/has-isolated-point.md), has
[countable $\pi$-character](../properties/countable-pi-character.md)
and is [Baire](../properties/baire.md).

## Proof

Each point has an isolated point belonging to all its neighbourhoods.
For an original point use $g$, for a connector use $w$, and for an
isolated point use the point itself.

The singleton of the chosen point is a one-element local $\pi$-base.
Moreover every nonempty open set meets the isolated points, while
every dense set contains all of them. Thus any intersection of dense
sets is dense. $\blacksquare$
