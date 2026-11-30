---
name: The open extension of a nonempty space is not Urysohn
kind: transfer
operator: open-extension
clauses:
  - [~result.urysohn]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_t25Space
---
## Statement

If $X$ is nonempty, then $X^{\triangledown}$ is not [Urysohn](../properties/urysohn.md).

## Proof

Choose $x \in X$, which is possible since $X$ is nonempty. The only open neighbourhood of $p$ is $X^{\triangledown}$, whose closure contains every open neighbourhood of $x$, so $p$ and $x$ have no open neighbourhoods with disjoint closures. $\blacksquare$
