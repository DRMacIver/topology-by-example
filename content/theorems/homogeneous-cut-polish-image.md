---
name: A connected Polish image in a homogeneous space with a cut point
kind: general
concerns:
  properties: [homogeneous, has-cut-point, separable, regular, t1, polish]
status: lean
lean: TopologyByExample.HomogeneousCut.line_of_connected_polish_image
---
## Statement

A separable regular $T_1$ [homogeneous](../properties/homogeneous.md)
space $X$ with a [cut point](../properties/has-cut-point.md) is homeomorphic
to the real line if some continuous map from a Polish space into $X$
has connected image with more than one point.

## Proof

The Polish domain is nonempty and hence admits a continuous surjection
from $\mathbb N^\mathbb N$. Composing preserves the image, so the
[criterion with Baire space](homogeneous-cut-analytic-test.md) applies. $\blacksquare$
