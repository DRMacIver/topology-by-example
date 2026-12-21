---
name: Countable dimension in private extensions
kind: transfer
operator: private-extension
rule: iff-all
property: countable-dimensional
status: lean
lean: TopologyByExample.PrivateExtension.countableDimensional_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$
is [countable-dimensional](../properties/countable-dimensional.md)
if and only if $X$ is.

## Proof

A countable cover of $X$ by zero-dimensional subspaces extends
to one of the private extension by adding the discrete subspace
of all leaves. Conversely, intersect a cover of the extension
with the original copy of $X$. A clopen basis restricts to a
clopen basis on any subspace. $\blacksquare$
