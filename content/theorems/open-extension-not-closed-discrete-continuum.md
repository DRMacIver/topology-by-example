---
name: Open extensions have no closed discrete subset of cardinality $\mathfrak{c}$
kind: transfer
operator: open-extension
clauses:
  - [~result.closed-discrete-continuum]
status: lean
lean: TopologyByExample.GapTransfers.not_closedDiscreteContinuum_openExtension
lean_proof: "TopologyByExample.GapTransfers.not_closedDiscreteContinuum_openExtension"
---
## Statement

The [open extension](../operators/open-extension.md) of any space never [contains a closed discrete subset of cardinality $\mathfrak{c}$](../properties/closed-discrete-continuum.md).

## Proof

Every open extension is compact, so every closed discrete subset of it is finite. $\blacksquare$
