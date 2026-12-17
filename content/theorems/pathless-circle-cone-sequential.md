---
name: Pathless circle cones preserve sequentiality on compact Hausdorff spaces and always reflect it
kind: transfer
operator: pathless-circle-cone
clauses:
  - [~arg1.compact, ~arg1.t2, ~arg1.sequential, result.sequential]
  - [~result.sequential, arg1.sequential]
status: lean
lean: TopologyByExample.PathlessCircleCone.sequential
lean_proof: "⟨fun _ _ _ ↦ TopologyByExample.PathlessCircleCone.sequential, TopologyByExample.PathlessCircleCone.inherited.2.2.2.1⟩"
---
## Statement

If $X$ is [compact](../properties/compact.md), [Hausdorff](../properties/t2.md), and [sequential](../properties/sequential.md), then the [pathless circle cone](../operators/pathless-circle-cone.md) $C_P(X)$ is sequential. Conversely, if $C_P(X)$ is sequential, then $X$ is sequential.

## Proof

When $X$ is compact Hausdorff and sequential, $X$ is locally compact, so its product with the sequential (indeed first countable) space $P$ is sequential; the quotient map $X \times P \to C_P(X)$ preserves sequentiality. Conversely, $X$ embeds as a closed subspace $X \times \{p_1\}$ of $C_P(X)$, which inherits sequentiality. $\blacksquare$
