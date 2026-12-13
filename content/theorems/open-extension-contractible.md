---
name: Every open extension is contractible
kind: transfer
operator: open-extension
clauses:
  - [result.contractible]
status: lean
lean: TopologyByExample.GapTransfers.contractibleSpace_openExtension
lean_proof: "TopologyByExample.GapTransfers.contractibleSpace_openExtension"
---
## Statement

The [open extension](../operators/open-extension.md) of any space is [contractible](../properties/contractible.md).

## Proof

Every point specialises to the adjoined point, so the piecewise homotopy equal to the identity on $[0, 1)$ and constant at the adjoined point at $t = 1$ is continuous. $\blacksquare$
