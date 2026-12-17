---
name: Paths in rational crosses
kind: transfer
operator: rational-cross
conditions: [arg1.nonempty]
clauses:
  - [~arg1.path-connected, result.path-connected]
  - [~result.path-connected, arg1.path-connected]
  - [~arg1.locally-path-connected, result.locally-path-connected]
  - [~result.locally-path-connected, arg1.locally-path-connected]
  - [~result.totally-path-disconnected]
status: lean
lean: TopologyByExample.RationalCross.pathConnected
lean_proof: "⟨fun _ ↦ TopologyByExample.RationalCross.pathConnected, fun _ ↦ TopologyByExample.RationalCross.path_seed, fun _ ↦ TopologyByExample.RationalCross.locallyPathConnected, fun _ ↦ (TopologyByExample.RationalCross.projection_quotient (X := X)).locallyPathConnectedSpace, TopologyByExample.RationalCross.not_totallyPathDisconnected⟩"
---
## Statement

The [rational cross](../operators/rational-cross.md) over a nonempty space $X$ contains a nonconstant path.
It is path connected exactly when $X$ is, and locally path connected
exactly when $X$ is locally path connected.

## Proof

Each vertical section contains a nonconstant path. In an open rectangle
with path-connected factors, one can travel along horizontal and vertical
sections using their intersections to change direction. Conversely,
projection onto $X$ is a quotient map. $\blacksquare$
