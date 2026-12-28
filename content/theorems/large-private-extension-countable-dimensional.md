---
name: Countable dimension of large private extensions
kind: transfer
operator: large-private-extension
rule: iff-all
property: countable-dimensional
status: lean
lean: TopologyByExample.LargePrivateExtension.countableDimensional_iff
---
## Statement

The [large private extension](../operators/large-private-extension.md)
of $X$ is [countable-dimensional](../properties/countable-dimensional.md)
if and only if $X$ is.

## Proof

A countable cover by zero-dimensional subspaces restricts to one
on $i(X)$, since clopen bases restrict to subspaces.
In the other direction, any such cover of $i(X)$ needs just one
more zero-dimensional subspace, the discrete set of leaves.
$\blacksquare$
