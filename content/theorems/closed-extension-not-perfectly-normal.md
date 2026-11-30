---
name: The closed extension of a nonempty space is not perfectly normal
kind: transfer
operator: closed-extension
clauses:
  - [~result.perfectly-normal]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ClosedExtension.not_perfectlyNormalSpace
---
## Statement

If $X$ is nonempty, then $X^+$ is not
[perfectly normal](../properties/perfectly-normal.md).

## Proof

[Perfectly normal spaces are R₀](perfectly-normal-implies-r0.md), and
[the closed extension of a nonempty space is not R₀](closed-extension-not-r0.md).
$\blacksquare$

The condition is needed: the closed extension of the empty space is the one-point
space $\{p\}$, which is perfectly normal.
