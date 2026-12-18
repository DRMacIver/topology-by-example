---
name: Complete normality in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: completely-normal
status: lean
lean: TopologyByExample.PrivateExtension.completelyNormal_iff
---
## Statement

The [private extension](../operators/private-extension.md) is completely normal
if and only if $X$ is completely normal.

## Proof

Suppose $X$ is completely normal. Given two separated sets, separate
their traces in $X$ by disjoint open sets and expand these. From each
expansion remove the closure of the opposite set. These open sets still
cover the respective traces. Any remaining points to cover are isolated
leaves, which may now be added to the appropriate open sets without
losing disjointness. Conversely, complete normality passes to subspaces. $\blacksquare$
