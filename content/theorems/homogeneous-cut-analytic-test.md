---
name: Recognising the line by a single connected analytic subspace
kind: general
concerns:
  properties: [homogeneous, has-cut-point, separable, regular, t1, polish]
status: lean
lean: TopologyByExample.HomogeneousCut.line_iff
---
## Statement

Let $X$ be a separable regular $T_1$
[homogeneous space](../properties/homogeneous.md) with a
[cut point](../properties/has-cut-point.md).
Then $X$ is homeomorphic to the [real line](../spaces/real-line/index.md)
if and only if some continuous map from the
[Baire space](../spaces/baire-space/index.md) $\mathbb N^\mathbb N$ to
$X$ has a connected image with at least two points.

## Proof

The space $X$ is [uncountable](regular-connected-uncountable.md).
Give it the [order obtained from its cuts](homogeneous-spaces-cut-point-order.md).
As in the [ordered line characterisation](connected-separable-lots-homogeneous-nontrivial-characterisation.md),
the order topology gives a continuous bijection $f:X\to\mathbb R$
under which every self-homeomorphism of $X$ induces one of the line.
Indeed, each such homeomorphism carries rays to rays, the components
of punctures. The ordered space is connected, separable and homogeneous.

If $g$ has connected nontrivial image, then $fg$ has an interval
of positive length in its image. Thus the
[open mapping test](homogeneous-bijection-polish-image.md) applies.
Conversely the real line, like every nonempty Polish space, is a
continuous image of $\mathbb N^\mathbb N$. $\blacksquare$
