---
name: An open extension is locally relatively compact
kind: transfer
operator: open-extension
clauses:
  - [result.locally-relatively-compact]
status: lean
lean: TopologyByExample.OpenExtension.locallyRelativelyCompactSpace
---
## Statement

$X^{\triangledown}$ is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

The space is [compact](open-extension-compact.md), so each point lies in the open set $X^{\triangledown}$, whose closure $X^{\triangledown}$ is compact. $\blacksquare$
