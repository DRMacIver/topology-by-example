---
name: First countability of shared extensions
kind: transfer
operator: shared-extension
rule: iff-all
property: first-countable
status: lean
lean: TopologyByExample.SharedExtension.firstCountable_iff
---
## Statement

The [shared extension](../operators/shared-extension.md) is first countable
if and only if $X$ is first countable.

## Proof

Expand each member $U$ of a countable open neighbourhood basis at
$x\in X$ to $E(U)$. These sets give a countable neighbourhood basis at
$x$ in the extension. All added points are isolated. Conversely, first
countability passes to the subspace $X$. $\blacksquare$
