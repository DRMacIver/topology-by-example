---
name: Borel’s conjecture and metrizable images of δ-spaces
kind: general
status: lean
axioms: [borel-conjecture]
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.countable_range
concerns: {properties: [metrizable, countable]}
---
## Statement

[Borel’s conjecture](../axioms/borel-conjecture.md) asserts that every subset of the real line of
[strong measure zero](delta-strong-measure-zero.md) is countable.

If Borel’s conjecture holds, every continuous map from a space with
the [$\delta$ property](delta-cover-by-finite-tests.md) to a metrizable
space has countable range.

## Proof

Let $X$ have the $\delta$ property. Every continuous real image of
$X$ has [strong measure zero](delta-strong-measure-zero.md), hence
is countable by hypothesis.

Let $Z$ be a nonempty metrizable continuous image of $X$. Endow $Z$
with a compatible metric and take $Z$ itself as the target. The same
image theorem gives strong measure zero in $Z$, so $Z$ is
[separable](strong-measure-zero-separable.md). The [criterion using real
functions](countable-real-images-metrizable.md) now gives countability.
$\blacksquare$
