---
name: Countable covers and projective covering properties
kind: general
concerns: {properties: [projectively-sigma-compact, projectively-menger, projectively-rothberger, projectively-hurewicz]}
status: lean
lean: TopologyByExample.Projectively.CountablyAdditive.of_images
---
## Statement

Each of the properties [projectively σ-compact](../properties/projectively-sigma-compact.md),
[projectively Menger](../properties/projectively-menger.md), [projectively Rothberger](../properties/projectively-rothberger.md)
and [projectively Hurewicz](../properties/projectively-hurewicz.md) passes from the members
of a countable cover by subspaces to the whole space.

## Proof

Take a continuous map of $X$ onto a separable metrizable space $Z$.
The images of the covering subspaces are separable metrizable, and
they form a countable cover of $Z$. For σ-compactness concatenate
their countable compact covers. For the Menger or Rothberger property,
split a sequence of covers into disjoint infinite subsequences, one per
subspace image. Make the selections in each subsequence on the traces
of the covers there, then take the corresponding original sets. Every
point belongs to one of the images, so the resulting selections cover
$Z$. For the Hurewicz property use the
[countable cover theorem](hurewicz-countable-covers.md). $\blacksquare$
