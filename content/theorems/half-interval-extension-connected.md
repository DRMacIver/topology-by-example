---
name: Half-interval extensions are path connected and not totally disconnected
kind: transfer
operator: half-interval-extension
clauses:
  - [result.connected]
  - [result.path-connected]
  - [~result.totally-disconnected]
status: lean
lean: TopologyByExample.HalfIntervalExtension.path_connected_properties
lean_proof: "⟨TopologyByExample.HalfIntervalExtension.preconnectedSpace, TopologyByExample.HalfIntervalExtension.pathPreconnectedSpace, TopologyByExample.HalfIntervalExtension.not_totallyDisconnectedSpace⟩"
---
## Statement

For any space $X$, the [half-interval extension](../operators/half-interval-extension.md) $X \cup (0, 1]$ is [connected](../properties/connected.md), [path connected](../properties/path-connected.md), and not [totally disconnected](../properties/totally-disconnected.md).

## Proof

For any $x \in X$, sending $0 \mapsto x$ and $t \in (0, 1] \mapsto t$ gives a continuous path joining $x$ to $1 \in (0, 1]$. Every point of $(0, 1]$ also joins to $1$ within the interval by linear interpolation. Since the resulting space is path connected and has more than one point, it is connected and not totally disconnected. $\blacksquare$
