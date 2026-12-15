---
name: Every interval fan is path connected
kind: transfer
operator: interval-fan
clauses:
  - [result.path-connected]
status: lean
lean: TopologyByExample.IntervalFan.pathConnected
lean_proof: "⟨TopologyByExample.IntervalFan.pathConnected.joined⟩"
---
## Statement

Every [interval fan](../operators/interval-fan.md) is
[path connected](../properties/path-connected.md).

## Proof

Join each point to the apex along its interval, using a constant path
at the apex itself. Reversing one of two such paths and concatenating
joins any two points. $\blacksquare$
