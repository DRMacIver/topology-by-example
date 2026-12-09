---
name: A closed extension preserves sequentiality
kind: transfer
operator: closed-extension
clauses:
  - [~arg1.sequential, result.sequential]
status: lean
lean: TopologyByExample.closedExtension_sequentialSpace
---
## Statement

If $X$ is [sequential](../properties/sequential.md), then so is its closed extension $X^*$.

## Proof

Let $S \subseteq X^*$ be sequentially closed. If the added point $p$ belongs to $S$, then every point of $X^*$ is a limit of the constant sequence $(p)$, so $S = X^*$ is closed. Otherwise $S \subseteq X$ is sequentially closed in $X$, hence closed in $X$, and therefore closed in $X^*$ since $X$ is closed in $X^*$. $\blacksquare$
