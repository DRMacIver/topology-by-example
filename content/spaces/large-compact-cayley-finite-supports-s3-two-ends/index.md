---
name: Large Cayley network for the countable Boolean group times S₃ with two ends per side
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: (TopologyByExample.Cayley.Compact.Ends.large (TopologyByExample.Cayley.FiniteSupports × TopologyByExample.Cayley.Triangle) TopologyByExample.Cayley.Compact.Ends.Pair).Space
  module: TopologyByExample.Spaces.CayleyThickExamples
forms:
  subject: the large Cayley network for the countable Boolean group times S₃ with two ends per side
---
## Definition

Let $X$ be the [original network](../compact-cayley-finite-supports-s3-two-ends/index.md) and
$S$ its set of source vertices.
Let $K$ be the [large rigid dyadic continuum](../large-rigid-dyadic-continuum/index.md)
and let $o$ be the image of the zero vector. Take the subspace
$$
 (X \times \{o\}) \cup (S \times K) \subseteq X \times K.
$$

## Description

Attaching these copies of $K$ gives a [compact](compact.md)
[connected](connected.md) [nonmetrizable](metrizable.md) space with the
[same homeomorphism group](finite-homeomorphism-group.md) as $X$.
