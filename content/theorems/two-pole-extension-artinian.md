---
name: Artinian spaces and the two-pole extension
kind: transfer
operator: two-pole-extension
rule: iff-all
property: artinian
status: lean
lean: TopologyByExample.ArtinianSpace.twoPoleExtension_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md)
$S(X)$ is [Artinian](../properties/artinian.md) if and only if $X$ is.

## Proof

The original space is a [subspace](subspace-artinian.md), so it inherits
the Artinian property from the extension. Conversely, its complement
consists of the two poles. Apply the
[finite extension theorem](artinian-finite-extension.md). $\blacksquare$
