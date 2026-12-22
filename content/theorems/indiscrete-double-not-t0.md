---
name: The indiscrete double of a nonempty space is not T₀
kind: transfer
operator: indiscrete-double
clauses:
  - [~result.t0]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.IndiscreteDouble.not_t0Space
---
## Statement

If $X$ is nonempty, then its [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ is not [T₀](../properties/t0.md).

## Proof

For any $x \in X$, the distinct points $(x, 0)$ and $(x, 1)$ have the same open neighbourhoods in $X \times I_2$. $\blacksquare$
