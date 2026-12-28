---
name: σ-discreteness of large private extensions
kind: transfer
operator: large-private-extension
rule: iff-all
property: sigma-discrete
status: lean
lean: TopologyByExample.LargePrivateExtension.sigmaDiscrete_iff
---
## Statement

The [large private extension](../operators/large-private-extension.md)
of $X$ is [σ-discrete](../properties/sigma-discrete.md)
if and only if $X$ is.

## Proof

A countable cover by discrete subspaces restricts to such a cover
of $i(X)$. Conversely, a cover of the original copy by countably
many discrete subspaces extends to the whole space by adding the
set of all leaves as a single discrete subspace. $\blacksquare$
