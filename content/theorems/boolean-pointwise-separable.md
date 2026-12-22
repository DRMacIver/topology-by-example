---
name: Separability of Boolean pointwise functions by clopen separation
kind: general
concerns:
  properties: [totally-separated, separable, countable-network]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.separable_bool_iff_countable_separating
---
## Statement

Let $X$ be [totally separated](../properties/totally-separated.md) and
$2$ the [discrete two-point space](../spaces/finite-discrete/index.md).
The [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,2)$ is [separable](../properties/separable.md) exactly when
some countable family of clopen sets separates the points of $X$.

## Proof

Identify each clopen set with its indicator. Every dense family of
continuous Boolean functions separates points, by the
[evaluation argument](pointwise-function-space-compression-totally-separated.md).
Thus a countable dense set gives the required family.

Conversely, let $D$ be such a family. Then
$x\mapsto (\mathbf 1_U(x))_{U\in D}$ is a continuous injection
$i\colon X\to 2^D$. The countable cube is second countable, so
$C_p(2^D,2)$ has a
[countable network](pointwise-function-space-countable-network.md)
and is therefore [separable](countable-network-implies-hereditarily-separable.md).
Pullback by $i$ is continuous since evaluating $g\circ i$ at $x$
amounts to evaluating $g$ at $i(x)$. Its image is dense by
[clopen interpolation](pointwise-function-space-dense-clopen.md)
on the cube, since any finite list of values prescribed on $X$
can be prescribed on the corresponding distinct points of the cube.
The pullback of a countable dense set is therefore dense in $C_p(X,2)$.
$\blacksquare$
