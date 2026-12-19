---
name: A σ-compact pointwise space forces a discrete domain when the target contains an arc
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.completely-regular, ~arg1.t1, ~arg2.t2, ~result.sigma-compact, arg1.discrete, arg2.totally-path-disconnected]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.discrete_or_totallyPathDisconnected_of_sigmaCompact
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md)
and [$T_1$](../properties/t1.md), and let $Y$ be
[Hausdorff](../properties/t2.md) with a
[nonconstant path](../properties/totally-path-disconnected.md).
If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [σ-compact](../properties/sigma-compact.md), then
$X$ is [discrete](../properties/discrete.md).

## Proof

Choose a path with distinct endpoints. It
[contains an arc](hausdorff-path-contains-arc.md), so there is a
continuous injection $p\colon\mathbb R\to Y$. Indeed, one can first
map $t$ to $(1+e^{-t})^{-1}$ and then follow the arc.

Cover $C_p(X,Y)$ by compact sets $K_n$. Each $K_n$ is closed in the
full product $Y^X$, since this product is Hausdorff. Consider the Banach
space of bounded continuous functions from $X$ to $\mathbb R$ with
the supremum norm. The map $f\mapsto p\circ f$ from this space to
$Y^X$ is continuous, since each coordinate is continuous. The preimages
of the $K_n$ therefore form a countable closed cover of the Banach space.
By the Baire category theorem, one preimage contains a closed ball of
some radius $r>0$ about a function $f$.

For that $n$ consider the continuous map
$$
[0,1]^X\longrightarrow Y^X,\qquad
g\longmapsto \bigl(x\mapsto p(f(x)+r g(x))\bigr).
$$
It sends every continuous $g$ into $K_n$ by the choice of the ball.
These $g$ are dense in the cube by
[finite interpolation](pointwise-function-space-interpolation.md).
Since $K_n$ is closed, the map sends the entire cube into $K_n$.

For any $a\in X$ take $g$ to be the characteristic function of
$\{a\}$. Its image is continuous and differs from $p\circ f$ exactly
at $a$, by injectivity of $p$. The set where two continuous maps to a
Hausdorff space differ is open. Thus $\{a\}$ is open for every $a$.
$\blacksquare$
