---
name: Pathless circle cones over nonempty spaces are connected
kind: transfer
operator: pathless-circle-cone
clauses:
  - [result.connected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.PathlessCircleCone.connected
lean_proof: TopologyByExample.PathlessCircleCone.connected.toPreconnectedSpace
---
## Statement

If $X$ is nonempty, then the [pathless circle cone](../operators/pathless-circle-cone.md) $C_P(X)$ is [connected](../properties/connected.md).

## Proof

For each $x \in X$, the image of $\{x\} \times P$ in $C_P(X)$ is a continuous image of the connected space $P$ containing the apex. Because $C_P(X)$ is the union of these connected fibres sharing a common point, $C_P(X)$ is connected. $\blacksquare$
