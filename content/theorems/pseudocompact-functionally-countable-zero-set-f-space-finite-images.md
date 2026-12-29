---
name: Finite Tychonoff images of pseudocompact functionally countable F-spaces in the zero-set sense
kind: general
concerns: {properties: [pseudocompact, functionally-countable, zero-set-f-space, tychonoff-space, finite]}
status: lean
lean: TopologyByExample.FunctionallyCountable.finite_image_of_zeroSetF
---
## Statement

Let $X$ be a [pseudocompact](../properties/pseudocompact.md),
[functionally countable](../properties/functionally-countable.md)
[F-space in the zero-set sense](../properties/zero-set-f-space.md).
Every continuous map from $X$ to a
[Tychonoff](../properties/tychonoff-space.md) space has
[finite](../properties/finite.md) image.

## Proof

Functional countability makes $X$
[strongly zero-dimensional](functionally-countable-implies-strongly-zero-dimensional.md).
An infinite Tychonoff image would therefore give a
[continuous surjection onto Cantor space](pseudocompact-zero-set-f-space-cantor-image.md).
But [Cantor space](../spaces/cantor-set/index.md) is metrizable and
[uncountable](contains-cantor-set-uncountable-compact.md), whereas every
[metrizable image of $X$ is countable](functionally-countable-metrizable-images.md).
$\blacksquare$
