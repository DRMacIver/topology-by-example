---
name: Vertical lines over a finite space and a long initial chain
kind: general
concerns:
  properties: [finite, t0, rigid, abelian-homeomorphism-group]
  operators: [product]
status: lean
lean: TopologyByExample.InitialChain.preserves
---
## Statement

Let $X$ be a [finite](../properties/finite.md) [T₀](../properties/t0.md)
space of size $n$, and let $Y$ be T₀. Order points by $u\le v$ if
$v\in\overline{\{u\}}$. Suppose $Y$ starts with a chain
$b_0<\dots<b_{n+1}$ below every other point of $Y$.
For every homeomorphism of $X\times Y$, the first coordinate of the
image of $(x,y)$ depends only on $x$. Thus the homeomorphism permutes
the vertical lines.

## Proof

Fix $x$ and consider the images of the points $(x,b_i)$. The interval
between any two of these is a chain. If the endpoints differed in both
coordinates, the other two corners of the rectangle would be
incomparable points in the interval, as in the
[case of an infinite chain](product-rigid-chain-action.md).
Thus every pair of images agrees in at least one coordinate. They must
all agree in the first coordinate, since agreement in the second would
leave room for only $n$ distinct images.

Suppose $(x,b_0)$ maps to $(a,y)$ with $y\ne b_0$. Then $(a,b_0)$
and $(a,b_1)$ both lie below $(a,y)$. Their preimages agree in the
first coordinate by the preceding argument for the inverse. Both
preimages lie below $(x,b_0)$, so both have second coordinate $b_0$.
This contradicts injectivity.

The bottom layer is therefore invariant in both directions. The
greatest point of this layer below $(x,y)$ is $(x,b_0)$. Recovering
the first coordinate in this way commutes with every homeomorphism.
$\blacksquare$
