---
name: Closed extensions of nontrivial spaces are not almost discrete
kind: transfer
operator: closed-extension
conditions: [arg1.nontrivial]
clauses:
  - [~result.almost-discrete]
status: lean
lean: TopologyByExample.GapTransfers.not_almostDiscreteSpace_closedExtension
lean_proof: "TopologyByExample.GapTransfers.not_almostDiscreteSpace_closedExtension"
---
## Statement

If $X$ has at least two points, then its [closed extension](../operators/closed-extension.md) is not [almost discrete](../properties/almost-discrete.md).

## Proof

Every nonempty open set of the closed extension contains the adjoined point, so no point of $X$ is isolated; with at least two points in $X$, there are at least two non-isolated points. $\blacksquare$
