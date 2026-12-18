---
name: Pathless circle cones preserve and reflect the countable chain condition
kind: transfer
operator: pathless-circle-cone
clauses:
  - [~arg1.countable-chain-condition, result.countable-chain-condition]
  - [~result.countable-chain-condition, arg1.countable-chain-condition]
status: lean
lean: TopologyByExample.PathlessCircleCone.chains
lean_proof: "⟨TopologyByExample.PathlessCircleCone.chains.mp, TopologyByExample.PathlessCircleCone.chains.mpr⟩"
---
## Statement

The [pathless circle cone](../operators/pathless-circle-cone.md) $C_P(X)$ satisfies the [countable chain condition](../properties/countable-chain-condition.md) if and only if $X$ does.

## Proof

Because $P$ is separable, $X \times P$ satisfies the countable chain condition whenever $X$ does, and the continuous surjection $X \times P \to C_P(X)$ preserves it. Conversely, the punctured cylinder $X \times (P \setminus \{p_0\})$ is an open subspace of $C_P(X)$ projecting continuously onto $X$, so the countable chain condition reflects back to $X$. $\blacksquare$
