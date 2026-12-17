---
name: Every indiscrete double is limit-point compact
kind: transfer
operator: indiscrete-double
clauses:
  - [result.limit-point-compact]
status: lean
lean: TopologyByExample.IndiscreteDouble.limitPointCompact
---
## Statement

For every topological space $X$, the [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ is [limit point compact](../properties/limit-point-compact.md).

## Proof

Every infinite (indeed every nonempty) subset $S \subseteq X \times I_2$ contains some point $(x, i)$, and its indiscrete partner $(x, 1-i)$ is an accumulation point of $S$. $\blacksquare$
