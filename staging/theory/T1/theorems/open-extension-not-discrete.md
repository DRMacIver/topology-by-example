---
name: The open extension of a nonempty space is not discrete
kind: transfer
operator: open-extension
clauses:
  - [~result.discrete]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_discreteTopology
---
## Statement

If $X$ is nonempty, then $X^{\triangledown}$ is not [discrete](../properties/discrete.md).

## Proof

The set $\{p\}$ is not open: the only open set containing $p$ is $X^{\triangledown}$, which also contains the points of the nonempty set $X$. $\blacksquare$
