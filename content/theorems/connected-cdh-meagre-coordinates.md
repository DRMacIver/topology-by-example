---
name: Real coordinates taking every analytic subspace to a meagre set
kind: general
concerns:
  properties: [connected, separable, countable-dense-homogeneous, strongly-2-homogeneous, regular, polish]
status: lean
lean: TopologyByExample.HomogeneousCut.meagre_images_of_failure
---
## Statement

Let $X$ be connected, separable, regular and
[countable dense homogeneous](../properties/countable-dense-homogeneous.md).
If $X$ fails strong $2$-homogeneity there is a continuous bijection
$f:X\to\mathbb R$ taking every continuous image of a Polish space in
$X$ to a meagre set in $\mathbb R$. For every $x,y\in X$ one can
choose self-homeomorphisms $e,d$ of $X,\mathbb R$ respectively
such that $e(x)=y$ and $fe=df$.

## Proof

There is a [cut point](connected-separable-cdh-failure-cut.md).
The space has [closed points](separable-cdh-implies-t1.md), is
[uncountable](regular-connected-uncountable.md) and is
[homogeneous](separable-cdh-homogeneous-components.md).
The [order supplied by its cuts](homogeneous-spaces-cut-point-order.md)
gives an equivariant continuous bijection to the line as in the
[ordered line characterisation](connected-separable-lots-homogeneous-nontrivial-characterisation.md).
Indeed, the order topology is connected, separable and homogeneous
because homeomorphisms carry the two sides of punctures to the two
sides at their images.

If any continuous Polish image had nonmeagre real coordinates, the
[open mapping test](homogeneous-bijection-polish-image.md) would make
$f$ a homeomorphism. But affine homeomorphisms of the line can match
any two ordered pairs of distinct points. $\blacksquare$
