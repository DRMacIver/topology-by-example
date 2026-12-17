---
name: Pathless circle cones over nonempty spaces are not sequentially discrete
kind: transfer
operator: pathless-circle-cone
clauses:
  - [~result.sequentially-discrete]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.PathlessCircleCone.not_sequentiallyDiscrete
lean_proof: TopologyByExample.PathlessCircleCone.not_sequentiallyDiscrete
---
## Statement

If $X$ is nonempty, then the [pathless circle cone](../operators/pathless-circle-cone.md) $C_P(X)$ is not [sequentially discrete](../properties/sequentially-discrete.md).

## Proof

For a chosen $x_0 \in X$, the fibre map $p \mapsto q(x_0, p)$ is a continuous injection from the nontrivial connected first-countable space $P$ into $C_P(X)$. If $C_P(X)$ were sequentially discrete, then $P$ would be sequentially discrete and first countable, hence discrete, contradicting that $P$ is connected and nontrivial. $\blacksquare$
