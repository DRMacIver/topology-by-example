---
name: Actions on a product distinguished by the absence of a retraction
kind: general
concerns:
  properties: [t0, hereditarily-connected, artinian, rigid, countable, countably-compact, locally-finite,
    nontrivial-point-stabilizers, homeomorphism-fixed-point-property]
  operators: [product]
status: lean
lean: TopologyByExample.RigidChainProduct.action_of_bounds
---
## Statement

Let $X$ and $Y$ be [T₀](../properties/t0.md) spaces, with $Y$
nonempty, [hereditarily connected](../properties/hereditarily-connected.md)
and [Artinian](../properties/artinian.md). Suppose one of the following holds.

* $X$ is [countable](../properties/countable.md) and $Y$ is uncountable.
* $X$ is [countably compact](../properties/countably-compact.md)
  and $Y$ fails to be countably compact.
* $X$ is [locally finite](../properties/locally-finite.md) and $Y$
  fails to be locally finite.

Then $f\mapsto f\times\mathrm{id}_Y$ is an isomorphism from the
homeomorphism group of $X$ onto that of $X\times Y$.

## Proof

Under each hypothesis there can be no continuous maps $r\colon X\to Y$
and $s\colon Y\to X$ with $r\circ s=\mathrm{id}_Y$. In the first
two cases this follows because $r$ would be a continuous surjection.
In the third, $s$ would be injective, so finite neighbourhoods of
$s(y)$ would pull back to finite neighbourhoods of $y$.

Let $e$ be a homeomorphism of $X\times Y$. Order points by
$p\le q$ if $q\in\overline{\{p\}}$. This is a linear order on $Y$,
since each two-point subspace is connected. As in the
[finite case](product-rigid-chain-action.md), any two points of a
vertical line $\{x\}\times Y$ bound a linearly ordered interval,
so their images agree in at least one coordinate. Otherwise the
remaining two corners of the rectangle they span would be
incomparable points of the image interval.

If any two images on this line have distinct first coordinates,
they have the same second coordinate $v$, and all the other images
on the line also have second coordinate $v$ by comparison with
these two. But then the continuous map
\[
 r\colon X\longrightarrow Y,\qquad u\longmapsto \pi_Y(e^{-1}(u,v))
\]
has the continuous right inverse $s(t)=\pi_X(e(x,t))$, a contradiction.

Thus $e$ takes each vertical line into a vertical line. The same
holds for its inverse, so $e$ permutes the lines. This gives a
homeomorphism of $X$, by restricting $e$ and its inverse to a
horizontal section and projecting. On each vertical line the
second coordinate gives a homeomorphism of $Y$, hence the identity
by [rigidity](artinian-hereditarily-connected-t0-implies-rigid.md).
This proves surjectivity of the indicated homomorphism. Injectivity
follows from nonemptiness of $Y$.
