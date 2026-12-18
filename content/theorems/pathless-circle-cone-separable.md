---
name: Pathless circle cones preserve and reflect separability
kind: transfer
operator: pathless-circle-cone
clauses:
  - [~arg1.separable, result.separable]
  - [~result.separable, arg1.separable]
status: lean
lean: TopologyByExample.PathlessCircleCone.separable
lean_proof: "⟨TopologyByExample.PathlessCircleCone.separable.mp, TopologyByExample.PathlessCircleCone.separable.mpr⟩"
---
## Statement

The [pathless circle cone](../operators/pathless-circle-cone.md) $C_P(X)$ is [separable](../properties/separable.md) if and only if $X$ is separable.

## Proof

Because $P$ is separable, $X \times P$ and its continuous image $C_P(X)$ are separable whenever $X$ is separable. Conversely, if $C_P(X)$ is separable, then its open subspace $X \times (P \setminus \{p_0\})$ is separable, and projecting continuously onto $X$ shows that $X$ is separable. $\blacksquare$
