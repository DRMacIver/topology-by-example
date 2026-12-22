---
name: Artinian spaces and the one-point compactification
kind: transfer
operator: one-point-compactification
rule: iff-all
property: artinian
status: lean
lean: TopologyByExample.ArtinianSpace.onePoint_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
$X^{*}$ is [Artinian](../properties/artinian.md) if and only if $X$ is.

## Proof

The original space is a [subspace](subspace-artinian.md), so it inherits
the Artinian property from the extension. Conversely, its complement
consists of the point $\infty$. Apply the
[finite extension theorem](artinian-finite-extension.md). $\blacksquare$
