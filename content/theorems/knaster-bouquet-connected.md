---
name: 'Connectedness of the Knaster–Kuratowski bouquet'
kind: transfer
operator: knaster-bouquet
clauses:
  - [result.connected]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.instPreconnectedSpace
lean_proof: "inferInstance"
---
## Statement

Every [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md) is [connected](../properties/connected.md).

## Proof

For an empty base this is a singleton. Otherwise the maps from the
[fan](../spaces/knaster-kuratowski-fan/connected.md) into its individual
copies are continuous by the neighbourhood description. Their connected
images cover the space and share the apex. $\blacksquare$
