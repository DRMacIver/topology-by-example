---
name: Connectedness of rational crosses
kind: transfer
operator: rational-cross
conditions: [arg1.nonempty]
clauses:
  - [~arg1.connected, result.connected]
  - [~arg1.locally-connected, result.locally-connected]
  - [~result.locally-connected, arg1.locally-connected]
status: lean
lean: TopologyByExample.RationalCross.connected
lean_proof: "⟨fun _ ↦ TopologyByExample.RationalCross.connected, fun _ ↦ TopologyByExample.RationalCross.locallyConnected, fun _ ↦ (TopologyByExample.RationalCross.projection_quotient (X := X)).locallyConnectedSpace⟩"
---
## Statement

The [rational cross](../operators/rational-cross.md) over a nonempty connected space is connected.
For nonempty $X$, local connectedness of the cross is equivalent to local
connectedness of $X$.

## Proof

In a rectangle with open connected factors, each horizontal section meets each
vertical section, and both kinds occur by density. Their union is connected.
Apply this first to the whole product and then to a basis of open rectangles.
Conversely, projection onto $X$ is a quotient map because it has a continuous
section. $\blacksquare$
