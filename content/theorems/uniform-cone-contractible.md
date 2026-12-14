---
name: Every uniform cone is contractible
kind: transfer
operator: uniform-cone
clauses:
  - [result.contractible]
status: lean
lean: TopologyByExample.GapTransfers.contractibleSpace_uniformCone
lean_proof: "TopologyByExample.GapTransfers.contractibleSpace_uniformCone"
---
## Statement

The [uniform cone](../operators/uniform-cone.md) over any space is [contractible](../properties/contractible.md).

## Proof

Scaling the height coordinate of each point $(x, h)$ to $(1 - t)h$ (and sending height $0$ to the apex) defines a continuous homotopy from the identity to the constant map at the apex. $\blacksquare$
