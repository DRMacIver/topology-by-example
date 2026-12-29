---
name: σ-discreteness of the open extension
kind: transfer
operator: open-extension
rule: iff-all
property: sigma-discrete
status: lean
lean: TopologyByExample.OpenExtension.sigmaDiscrete_iff
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$
is [σ-discrete](../properties/sigma-discrete.md) if and only if $X$ is.

## Proof

*From $X$ to the extension.* Since
[$X$ embeds as a subspace](open-extension-open-subspace.md), each
discrete subspace of $X$ stays discrete in the extension. To a countable
cover by such subspaces add the singleton of the new point, which is
discrete in its subspace topology.

*From the extension to $X$.* Restriction of a countable cover by
discrete subspaces gives such a cover of $X$. $\blacksquare$
