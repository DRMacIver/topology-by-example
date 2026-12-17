---
name: Pathless circle cones preserve total path-disconnectedness
kind: transfer
operator: pathless-circle-cone
clauses:
  - [~arg1.totally-path-disconnected, result.totally-path-disconnected]
status: lean
lean: TopologyByExample.PathlessCircleCone.totallyPathDisconnected
lean_proof: "fun _ ↦ TopologyByExample.PathlessCircleCone.totallyPathDisconnected"
---
## Statement

If $X$ is [totally path-disconnected](../properties/totally-path-disconnected.md), then the [pathless circle cone](../operators/pathless-circle-cone.md) $C_P(X)$ is totally path-disconnected.

## Proof

Let $\gamma : [0, 1] \to C_P(X)$ be a path. Because the height map $h : C_P(X) \to P$ is continuous and $P$ is totally path-disconnected, $h \circ \gamma$ is constant with some value $p \in P$. If $p = p_0$, then $\gamma$ stays at the apex. Otherwise $\gamma$ stays in the open punctured cylinder $X \times (P \setminus \{p_0\})$, where projecting to $X$ yields a path in the totally path-disconnected space $X$, so $\gamma$ is constant. $\blacksquare$
