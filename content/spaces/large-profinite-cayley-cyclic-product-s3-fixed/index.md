---
name: Large Cayley network for a product of cyclic groups times S₃ with extra vertices
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: (TopologyByExample.Cayley.Compact.Profinite.large (TopologyByExample.Cayley.Compact.Profinite.CyclicProduct × TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 1).Space
  module: TopologyByExample.Spaces.CayleyThickExamples
forms:
  subject: the large Cayley network for a product of cyclic groups times S₃ with extra vertices
---
## Definition

Let $X$ be the [original network](../profinite-cayley-cyclic-product-s3-fixed/index.md) and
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
