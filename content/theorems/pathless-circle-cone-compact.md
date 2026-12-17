---
name: Pathless circle cones over compact spaces are compact
kind: transfer
operator: pathless-circle-cone
clauses:
  - [~arg1.compact, result.compact]
status: lean
lean: TopologyByExample.PathlessCircleCone.compact
lean_proof: "fun _ ↦ TopologyByExample.PathlessCircleCone.compact"
---
## Statement

If $X$ is [compact](../properties/compact.md), then the [pathless circle cone](../operators/pathless-circle-cone.md) $C_P(X)$ is compact.

## Proof

Both $X$ and the [pathless circle limit](../spaces/pathless-circle-limit/index.md) $P$ are compact, so $X \times P$ is compact, and its continuous quotient $C_P(X)$ is compact. $\blacksquare$
