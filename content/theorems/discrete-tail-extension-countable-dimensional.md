---
name: Countable dimension of discrete tail extensions
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: countable-dimensional
status: lean
lean: TopologyByExample.DiscreteTailExtension.countableDimensional_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md) of $X$
is [countable-dimensional](../properties/countable-dimensional.md)
if and only if $X$ is.

## Proof

A countable cover of $X$ by zero-dimensional subspaces extends to
such a cover of the extension on adding the discrete subspace of
all leaves. Conversely, a zero-dimensional subspace remains
zero-dimensional on intersection with the roots, since its clopen
base restricts to a clopen base there. $\blacksquare$
