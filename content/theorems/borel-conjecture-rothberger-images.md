---
name: Borel’s conjecture and metrizable images of Rothberger spaces
kind: general
status: lean
axioms: [borel-conjecture]
lean: TopologyByExample.SelectionPrinciples.Rothberger.countable_range
concerns: {properties: [rothberger, metrizable, countable]}
---
## Statement

If [Borel’s conjecture](../axioms/borel-conjecture.md) holds,
every continuous map from a [Rothberger](../properties/rothberger.md)
space to a metrizable space has countable range.

## Proof

Every continuous real image of a Rothberger space has
[strong measure zero](rothberger-strong-measure-zero.md), so Borel’s
conjecture makes it countable. Every nonempty metrizable continuous
image, equipped with a compatible metric and taken as the target, has
strong measure zero in itself. Hence it is
[separable](strong-measure-zero-separable.md), and the [criterion
using real functions](countable-real-images-metrizable.md) gives
countability. $\blacksquare$
