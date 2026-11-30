---
name: An open extension is compact
kind: transfer
operator: open-extension
clauses:
  - [result.compact]
status: lean
lean: TopologyByExample.OpenExtension.instCompactSpace
---
## Statement

$X^{\triangledown}$ is [compact](../properties/compact.md).

## Proof

Let $\mathcal{W}$ be an open cover of $X^{\triangledown}$. Some member contains $p$, and the only open set containing $p$ is $X^{\triangledown}$ itself, so that one member covers $X^{\triangledown}$. $\blacksquare$
