---
name: The closed extension of a nonempty space is not KC
kind: transfer
operator: closed-extension
clauses:
  - [~result.kc-space]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ClosedExtension.not_kcSpace
---
## Statement

If $X$ is nonempty, then $X^+$ is not [KC](../properties/kc-space.md).

## Proof

When $X$ is nonempty, $X^+$ is [not T₁](closed-extension-not-t1.md), whereas every KC space is T₁. $\blacksquare$
