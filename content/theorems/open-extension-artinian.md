---
name: Artinian spaces and the open extension
kind: transfer
operator: open-extension
rule: iff-all
property: artinian
status: lean
lean: TopologyByExample.ArtinianSpace.openExtension_iff
---
## Statement

The [open extension](../operators/open-extension.md)
$X^{\triangledown}$ is [Artinian](../properties/artinian.md) if and only if $X$ is.

## Proof

The original space is a [subspace](subspace-artinian.md), so it inherits
the Artinian property from the extension. Conversely, its complement
consists of the new point. Apply the
[finite extension theorem](artinian-finite-extension.md). $\blacksquare$
