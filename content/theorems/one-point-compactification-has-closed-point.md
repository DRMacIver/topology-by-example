---
name: One-point compactification preserves having a closed point
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.has-closed-point, result.has-closed-point]
status: lean
lean: TopologyByExample.onePoint_hasClosedPoint
---
## Statement

If $X$ [has a closed point](../properties/has-closed-point.md), then so does its one-point compactification $X^+$.

## Proof

If $\{x\}$ is closed in $X$, then $\{x\}$ is both closed and compact in $X$, so $X^+ \setminus \{x\}$ is an open neighbourhood of $\infty$ in $X^+$; hence $\{x\}$ is closed in $X^+$. $\blacksquare$
