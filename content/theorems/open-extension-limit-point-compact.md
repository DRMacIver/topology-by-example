---
name: An open extension is limit point compact
kind: transfer
operator: open-extension
clauses:
  - [result.limit-point-compact]
status: lean
lean: TopologyByExample.OpenExtension.limitPointCompact
---
## Statement

$X^{\triangledown}$ is [limit point compact](../properties/limit-point-compact.md).

## Proof

Let $A \subseteq X^{\triangledown}$ be infinite. The only neighbourhood of $p$ is $X^{\triangledown}$, and it contains a point of $A$ other than $p$, since $A$ has at least two points. So $p$ is an accumulation point of $A$. $\blacksquare$
