---
name: An open extension is countably compact
kind: transfer
operator: open-extension
clauses:
  - [result.countably-compact]
status: lean
lean: TopologyByExample.OpenExtension.countablyCompactSpace
---
## Statement

$X^{\triangledown}$ is [countably compact](../properties/countably-compact.md).

## Proof

Some member of a countable open cover contains $p$, so it is the whole space, and it alone is a finite subcover. $\blacksquare$
