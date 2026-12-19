---
name: Passing to the clopen image in pointwise function spaces
kind: general
concerns:
  properties: [zero-dimensional, t0, t2]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.clopenImage_reflection
---
## Statement

Let $\operatorname{Clop}(X)$ denote the clopen subsets of a space $X$.
Write $2$ for the [discrete two-point space](../spaces/finite-discrete/index.md).
Give
$$
Q(X)=\{q(x):x\in X\}\subseteq 2^{\operatorname{Clop}(X)},
\qquad q(x)(U)=\mathbf 1_U(x)
$$
the subspace topology. This **clopen image** is
[zero-dimensional](../properties/zero-dimensional.md) and
[Hausdorff](../properties/t2.md). The continuous surjection
$q\colon X\to Q(X)$ is a homeomorphism when $X$ is zero-dimensional
and [$T_0$](../properties/t0.md).

If $Y$ is zero-dimensional and $T_0$, pullback gives a homeomorphism
of [pointwise function spaces](../operators/pointwise-function-space.md)
$$
C_p(Q(X),Y)\longrightarrow C_p(X,Y),\qquad g\longmapsto g\circ q .
$$
In particular this applies to Boolean functions.

## Proof

The coordinates of $q$ are continuous by clopenness. Clopen cylinders
form a base in the Hausdorff cube, hence restrict to a clopen base on
$Q(X)$. Every clopen set in $X$ is the inverse image of one such
cylinder. When these sets form a base and separate points, $q$ is
therefore a homeomorphism.

For $f\in C_p(X,Y)$, distinct values of $f$ can be separated by a
clopen set in $Y$. Its inverse image separates the corresponding
points in $X$, so $f$ is constant on each fibre of $q$. Thus there
is a unique map $g$ on $Q(X)$ with $f=g\circ q$. For each clopen
$V\subseteq Y$, the set $g^{-1}(V)$ is the part of $Q(X)$ where
the $f^{-1}(V)$ coordinate equals one. This proves continuity of $g$
because the clopens form a base for $Y$.

Pullback is continuous since evaluation at $x$ after pullback is
evaluation at $q(x)$. The inverse map is continuous for the same
reason, choosing a representative of each point of $Q(X)$.
$\blacksquare$
