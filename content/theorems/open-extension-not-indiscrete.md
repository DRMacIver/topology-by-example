---
name: The open extension of a nonempty space is not indiscrete
kind: transfer
operator: open-extension
clauses:
  - [~result.indiscrete]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_indiscreteTopology
---
## Statement

If $X$ is nonempty, then $X^{\triangledown}$ is not [indiscrete](../properties/indiscrete.md).

## Proof

The set $X$ is open in $X^{\triangledown}$. It is nonempty, and it is not the whole space, since it misses $p$. $\blacksquare$
