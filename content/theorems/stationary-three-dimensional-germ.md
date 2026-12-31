---
name: A radial model for a stationary affine fixed point in dimension three
kind: general
concerns: {properties: [compact, cw-complex, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Germ.dilation
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric
[CW-complex](../properties/cw-complex.md). Suppose that an isotopy
$J_t$ from the identity fixes $p$ throughout. Let
$e:\mathbb R^3\to X$ be an open embedding with $e(0)=p$ and
$$
 J_1(e(y))=e(Ay)
$$
for $y$ near zero. Assume $A$ is a regular linear map, meaning
that both $A$ and $\mathrm{id}-A$ are invertible.

For any [finitely additive distribution of the Lefschetz number](lefschetz-finite-additivity.md)
$I$, one of the following holds.

* $I(\{p\},J_1)=-1$ and $A$ can be joined to $2\,\mathrm{id}$
  by a polygonal path of regular linear maps.
* $I(\{p\},J_1)=1$ and $A$ can be joined to
  $\tfrac12\,\mathrm{id}$ by such a path.

## Proof

The [affine index calculation](manifold-affine-fixed-point-index.md)
gives a polygonal path of regular maps from $A$ to
$\operatorname{diag}(c,a,b)$, where $c$ is $2$ or $1/2$ and
$a,b$ are independently $\pm1/2$. It also shows that the
contribution is $-1$ for $c=2$ and $1$ for $c=1/2$.
Only the germ at $p$ enters this calculation. If $b<0$, reverse
the last two signs simultaneously by a half turn in the transverse
plane, using two straight segments through the quarter turn as in
that calculation. We may therefore assume $b=1/2$.

Suppose $a=-1/2$. Subtraction from the identity preserves regularity
and affine interpolation. Thus the complementary linear part
$\mathrm{id}-A$ is joined by a regular path to
$\operatorname{diag}(1-c,3/2,1/2)$. By the
[complementary germ theorem](complementary-germ-index.md), a map
with the initial complementary germ contributes one at $p$.

Interchange the first two coordinates. The straight segment from
$\operatorname{diag}(3/2,1-c,1/2)$ to $\operatorname{diag}(2,0,0)$
has no nonzero fixed vectors, since the first entry stays above
one and both others stay below one. The local contribution stays
unchanged along all these segments, even on the last segment
where the endpoint has a kernel. The final germ contributes $-1$
by the affine index calculation. This contradiction proves $a=1/2$.

If $c=1/2$ we are done. Otherwise join the transverse block
$\tfrac12\,\mathrm{id}$ to $2\,\mathrm{id}$ by two straight
segments through a quarter turn $R$. Along either segment write
the matrix as $s\,\mathrm{id}+tR$. The two determinants
$s^2+t^2$ and $(1-s)^2+t^2$ are positive throughout, since $t=0$
occurs only at a scalar endpoint. Keeping the first coordinate
unchanged gives the required path in three dimensions.
$\blacksquare$
