---
name: Local connectedness of a pathless circle cone passes to its base
kind: transfer
operator: pathless-circle-cone
clauses:
  - [~result.locally-connected, arg1.locally-connected]
status: lean
lean: TopologyByExample.PathlessCircleCone.locallyConnected_reflection
lean_proof: TopologyByExample.PathlessCircleCone.locallyConnected_reflection
---
## Statement

If the [pathless circle cone](../operators/pathless-circle-cone.md) $C_P(X)$ is [locally connected](../properties/locally-connected.md), then $X$ is locally connected.

## Proof

The punctured cylinder $X \times (P \setminus \{p_0\})$ is an open subspace of $C_P(X)$, so it inherits local connectedness. Because $P \setminus \{p_0\}$ is nonempty, the projection onto $X$ is an open continuous surjection, so $X$ is locally connected. $\blacksquare$
