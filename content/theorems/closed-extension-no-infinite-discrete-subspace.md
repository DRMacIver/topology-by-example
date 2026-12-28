---
name: Discrete subspaces after adjoining a dense isolated point
kind: transfer
operator: closed-extension
rule: iff-all
property: no-infinite-discrete-subspace
status: lean
lean: TopologyByExample.ClosedExtension.noInfiniteDiscrete_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ has
[no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
if and only if $X$ has none.

## Proof

Every discrete subspace of $X$ remains discrete in $X^+$ because
$X$ is a [subspace](closed-extension-closed-subspace.md). Conversely
a discrete subspace of $X^+$ meets $X$ in a discrete subspace, and at
most one point lies outside $X$. $\blacksquare$
