---
name: The open extension of a nonempty space is not Hausdorff
kind: transfer
operator: open-extension
clauses:
  - [~result.t2]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_t2Space
---
## Statement

If $X$ is nonempty, then $X^{\triangledown}$ is not [Hausdorff](../properties/t2.md).

## Proof

Choose $x \in X$, which is possible since $X$ is nonempty. Every open set containing $p$ is $X^{\triangledown}$, so $p$ and $x$ have no disjoint neighbourhoods.

The condition is needed: the open extension of the empty space is a single point, which is Hausdorff. $\blacksquare$
