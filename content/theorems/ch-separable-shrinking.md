---
name: A shrinking principle for separable spaces equivalent to CH
kind: general
concerns: {properties: [separable, normal-hausdorff, countably-metacompact, sequential, countable-tightness, gdelta-points, shrinking]}
status: lean
lean: TopologyByExample.RudinDiagonal.ch_iff_separable
---
## Statement

The [continuum hypothesis](../axioms/ch.md) is equivalent to the
following statement. Every [separable](../properties/separable.md),
[normal Hausdorff](../properties/normal-hausdorff.md),
[countably metacompact](../properties/countably-metacompact.md)
space satisfying either of the following hypotheses is
[shrinking](../properties/shrinking.md).

* It is [sequential](../properties/sequential.md).
* It has [countable tightness](../properties/countable-tightness.md)
  and [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Assume CH. By Cantor's theorem $2^{\aleph_1}>\mathfrak c$, so
[Jones's lemma](not-two-pow-aleph-one-eq-c-separable-normal-implies-countable-extent.md)
gives countable extent. In the first case,
[sequentiality gives countable tightness](sequential-implies-countable-tightness.md),
and the space has
[cardinality at most the continuum](sequential-unique-sequential-limits-density-at-most-c-implies-cardinality-at-most-c.md)
since Hausdorff spaces have unique sequential limits.
The same cardinal bound holds in the second case by
[coding points with countable families of countable subsets of a dense set](regular-countable-tightness-density-at-most-c-gdelta-points-implies-cardinality-at-most-c.md).
In either case the
[shrinking theorem under CH](ch-countable-tightness-extent-shrinking.md)
applies.

For the converse it suffices to test the statement on
[Rudin's surface with translations](../spaces/translation-rudin-manifold/index.md).
It meets the common hypotheses, and
[plane charts](../spaces/translation-rudin-manifold/locally-n-euclidean.md)
give first countability, hence sequentiality. In fact it also has a
[$G_\delta$-diagonal](../spaces/translation-rudin-manifold/gdelta-diagonal.md).
[Shrinking on this one space implies CH](../spaces/translation-rudin-manifold/shrinking.md). $\blacksquare$
