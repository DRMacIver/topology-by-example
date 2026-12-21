---
name: Simple connectedness in private extensions
kind: transfer
operator: private-extension
rule: iff-all
property: simply-connected
status: lean
lean: TopologyByExample.PrivateExtension.simplyConnected_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$
is [simply connected](../properties/simply-connected.md) if and only if $X$ is.

## Proof

Projection is a [homotopy equivalence](private-extension-acyclic.md).
It induces a bijection of path components and an isomorphism of
fundamental groups at every base point. $\blacksquare$
