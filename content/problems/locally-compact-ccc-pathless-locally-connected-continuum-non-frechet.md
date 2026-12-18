---
name: Locally compact pathless locally connected ccc spaces of cardinality continuum failing the Fréchet–Urysohn property
origin: here
literature_search: 'We checked inverse-limit resolutions of paths, gated continua, and diagonal quotients of pathless continua, without finding a ZFC construction of a locally compact Hausdorff locally connected totally path-disconnected space with the countable chain condition and cardinality continuum that fails the Fréchet–Urysohn property, or a theorem ruling one out.'
status: open
axioms: [martins-axiom-aleph-one]
properties: [locally-compact, t2, totally-path-disconnected, locally-connected, countable-chain-condition, cardinality-c, frechet-urysohn]
combinations:
  - [locally-compact, t2, totally-path-disconnected, locally-connected, countable-chain-condition, cardinality-c, ~frechet-urysohn]
---
## Statement

Can one construct in ZFC a [locally compact](../properties/locally-compact.md) [Hausdorff](../properties/t2.md) [locally connected](../properties/locally-connected.md) [totally path-disconnected](../properties/totally-path-disconnected.md) space satisfying the [countable chain condition](../properties/countable-chain-condition.md) of [cardinality $\mathfrak{c}$](../properties/cardinality-c.md) that is [not Fréchet–Urysohn](../properties/frechet-urysohn.md)?

## What is known

Under [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md), every locally compact Hausdorff countably tight space with the countable chain condition is [separable](../theorems/ma-aleph-one-locally-compact-t2-ccc-countably-tight-implies-separable.md), ruling out nonseparable sequential examples under that axiom.

Relaxing any single hypothesis produces ZFC examples. Allowing the Fréchet–Urysohn property yields the [cube of the pathless circle limit](../spaces/pathless-circle-limit-cube/index.md) (first countable) and the [product of the pathless circle limit and its diagonal quotient](../spaces/pathless-diagonal-quotient-product/index.md) (Fréchet–Urysohn, not first countable). Allowing cardinality $2^{\mathfrak{c}}$ yields the [gated continuum](../spaces/gated-continuum/index.md) (separable) and the [gated slalom continuum](../spaces/gated-slalom-continuum/index.md) (nonseparable with the countable chain condition). Dropping the countable chain condition yields the [union of lexicographic squares over Franklin’s compactum](../spaces/franklin-squares/index.md) (sequential, not Fréchet–Urysohn) and the closed long lexicographic ray (not countably tight). Dropping local connectedness yields [pathless circle cones](../operators/pathless-circle-cone.md) over Franklin’s compactum, the compact Franklin–Rajagopalan space, and the slalom compactum. The inverse-limit path-resolution method that produces the pathless circle limit relies on every point being a $G_\delta$ set (for first-countable stages), while the transfinite gated resolution pushes the cardinality to $2^{\mathfrak{c}}$ and closed quotients of first-countable continua remain Fréchet–Urysohn.

## Combinations decided

This question decides whether the following combination of properties is realised by a topological space in ZFC:

* [locally compact](../properties/locally-compact.md), [Hausdorff](../properties/t2.md), [totally path-disconnected](../properties/totally-path-disconnected.md), [locally connected](../properties/locally-connected.md), [satisfying the countable chain condition](../properties/countable-chain-condition.md), of [cardinality $\mathfrak{c}$](../properties/cardinality-c.md), and [not Fréchet–Urysohn](../properties/frechet-urysohn.md).
