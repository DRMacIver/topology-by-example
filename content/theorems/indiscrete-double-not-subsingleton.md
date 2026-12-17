---
name: The indiscrete double of a nonempty space is not a subsingleton
kind: transfer
operator: indiscrete-double
clauses:
  - [~result.subsingleton]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.IndiscreteDouble.not_subsingleton
---
## Statement

If $X$ is nonempty, then its [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ has at least two points.

## Proof

For any $x \in X$, $(x, 0)$ and $(x, 1)$ are distinct points of $X \times I_2$. $\blacksquare$
