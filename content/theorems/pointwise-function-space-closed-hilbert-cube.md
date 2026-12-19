---
name: A closed Hilbert cube in a pointwise function space
kind: general
concerns:
  properties: [finite, completely-regular, t1, t2, totally-path-disconnected]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.closedHilbertCube
---
## Statement

Let $X$ be an infinite [completely regular](../properties/completely-regular.md)
[$T_1$](../properties/t1.md) space and $Y$ a [Hausdorff](../properties/t2.md)
space with a [nonconstant path](../properties/totally-path-disconnected.md).
Then the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ contains a closed copy of the
[Hilbert cube](../spaces/hilbert-cube/index.md).

## Proof

Write $I=[0,1]$ and choose distinct points $x_0,x_1,\ldots$ in $X$.
For each $n$ the complement of $\{x_0,\ldots,x_{n-1}\}$ is open and
contains $x_n$. By [finite interpolation](pointwise-function-space-interpolation.md)
there is a continuous $u_n:X\to I$ with $u_n(x_n)=1$ and $u_n(x_i)=0$
for $i<n$.

Define $g:I^{\mathbb N}\times X\to I$ by
$$
g(t,x)=\sum_{n=0}^{\infty}2^{-n-1}t_n u_n(x).
$$
The terms are continuous and lie between zero and $2^{-n-1}$, so the
series converges uniformly to a continuous function with values in $I$.
If $s$ and $t$ first differ at $i$, evaluation at $x_i$ gives
$$
g(t,x_i)-g(s,x_i)=2^{-i-1}(t_i-s_i)\ne 0.
$$
Indeed the earlier terms agree and every later term vanishes there.

A subpath with distinct endpoints [contains an arc](hausdorff-path-contains-arc.md),
so take a continuous injection $q:I\to Y$. Then $t\mapsto q\circ g(t,\cdot)$
is injective, and it is continuous since each evaluation is continuous in
$t$. The cube is [compact](countable-power-compact.md) and $C_p(X,Y)$
is Hausdorff as a subspace of $Y^X$, so this is a closed embedding.
$\blacksquare$
