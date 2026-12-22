---
name: Disjoint open sets in the finite support extension of a nonempty space
kind: transfer
operator: finite-support-extension
conditions: [arg1.nonempty]
clauses:
  - [~result.hyperconnected]
status: lean
lean: TopologyByExample.FiniteSupportExtension.not_hyperconnected
---
## Statement

If $X$ is nonempty, its [finite support extension](../operators/finite-support-extension.md)
fails to be hyperconnected.

## Proof

The [open copy of $X$](finite-support-extension-open-embedding.md) and
the [open singleton](finite-support-extension-isolated.md)
$\{v_\varnothing\}$ are disjoint nonempty open sets. $\blacksquare$
