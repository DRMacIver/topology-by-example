---
name: The open extension of a nonempty space is not KC
kind: transfer
operator: open-extension
clauses:
  - [~result.kc-space]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_kcSpace
---
## Statement

If $X$ is nonempty, then $X^{\triangledown}$ is not [KC](../properties/kc-space.md).

## Proof

If $X$ is nonempty, then $X^{\triangledown}$ is [not T₁](open-extension-not-t1.md), whereas every KC space is T₁ because singletons are compact. $\blacksquare$
