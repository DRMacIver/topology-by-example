---
name: The indiscrete double of a space with two points is not biconnected
kind: transfer
operator: indiscrete-double
clauses:
  - [~result.biconnected]
conditions: [arg1.nontrivial]
status: lean
lean: TopologyByExample.IndiscreteDouble.not_biconnectedSpace
---
## Statement

If $X$ has at least two points, then its [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ is not [biconnected](../properties/biconnected.md).

## Proof

If $X \times I_2$ is connected, then $X$ is connected and the two sheets $X \times \{0\}$ and $X \times \{1\}$ partition $X \times I_2$ into two disjoint connected sets each having at least two points. $\blacksquare$
