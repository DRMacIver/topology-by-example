---
name: Completely normal pathless circle cones have perfectly normal bases
kind: transfer
operator: pathless-circle-cone
clauses:
  - [~result.completely-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.PathlessCircleCone.perfect_of_completelyNormal
lean_proof: TopologyByExample.PathlessCircleCone.perfect_of_completelyNormal
---
## Statement

If the [pathless circle cone](../operators/pathless-circle-cone.md) $C_P(X)$ is [completely normal](../properties/completely-normal.md), then $X$ is [perfectly normal](../properties/perfectly-normal.md).

## Proof

The punctured cylinder $X \times (P \setminus \{p_0\})$ embeds into $C_P(X)$ and is therefore completely normal. Because $P \setminus \{p_0\}$ is first countable and non-discrete (as $P$ is connected and nontrivial), Katětov's theorem implies that $X$ is perfectly normal. $\blacksquare$
