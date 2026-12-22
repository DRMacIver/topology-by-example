---
name: Artinian spaces and the closed extension
kind: transfer
operator: closed-extension
rule: iff-all
property: artinian
status: lean
lean: TopologyByExample.ArtinianSpace.closedExtension_iff
---
## Statement

The [closed extension](../operators/closed-extension.md)
$X^{+}$ is [Artinian](../properties/artinian.md) if and only if $X$ is.

## Proof

The original space is a [subspace](subspace-artinian.md), so it inherits
the Artinian property from the extension. Conversely, its complement
consists of the new point. Apply the
[finite extension theorem](artinian-finite-extension.md). $\blacksquare$
