---
name: Every closed extension is contractible
kind: transfer
operator: closed-extension
clauses:
  - [result.contractible]
status: lean
lean: TopologyByExample.GapTransfers.contractibleSpace_closedExtension
lean_proof: "TopologyByExample.GapTransfers.contractibleSpace_closedExtension"
---
## Statement

The [closed extension](../operators/closed-extension.md) of any space is [contractible](../properties/contractible.md).

## Proof

The adjoined point is open and dense, so it specialises to every point of the space, yielding a continuous contraction. $\blacksquare$
