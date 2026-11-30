---
name: An open extension is normal
kind: transfer
operator: open-extension
clauses:
  - [result.normal]
status: lean
lean: TopologyByExample.OpenExtension.normalSpace
---
## Statement

$X^{\triangledown}$ is [normal](../properties/normal.md).

## Proof

Every nonempty closed set contains $p$, as its complement is an open set other than $X^{\triangledown}$. So of two disjoint closed sets one is empty, and the empty set and $X^{\triangledown}$ are disjoint open sets containing them. $\blacksquare$
