---
name: Pathless circle cones preserve sequential compactness
kind: transfer
operator: pathless-circle-cone
clauses:
  - [~arg1.sequentially-compact, result.sequentially-compact]
status: lean
lean: TopologyByExample.PathlessCircleCone.seqCompact
lean_proof: "fun _ ↦ TopologyByExample.PathlessCircleCone.seqCompact"
---
## Statement

If $X$ is [sequentially compact](../properties/sequentially-compact.md), then the [pathless circle cone](../operators/pathless-circle-cone.md) $C_P(X)$ is sequentially compact.

## Proof

The height space $P$ is compact and first countable, hence sequentially compact. Therefore $X \times P$ is sequentially compact, and its continuous image $C_P(X)$ is sequentially compact. $\blacksquare$
