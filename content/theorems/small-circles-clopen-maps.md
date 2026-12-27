---
name: 'Clopen separation of maps by small circles'
kind: general
concerns: {properties: [normal, t2, dim-at-most-one, connected]}
status: lean
lean: TopologyByExample.exists_isClopen_of_small_circles
---
## Statement

Let $Y$ be a normal Hausdorff space of
[dimension at most one](../properties/dim-at-most-one.md).
Suppose every neighbourhood of $x\in X$ contains an embedded circle.
If $f,g:X\to Y$ are continuous, $f$ is injective and $f(x)\ne g(x)$,
some clopen subset of $C(X,Y)$ in the compact-open topology contains
$f$ and misses $g$.

## Proof

Separate $f(x)$ and $g(x)$ by disjoint open sets. In the intersection
of their respective preimages choose a circle $e:S^1\to X$.
The images of $fe$ and $ge$ are disjoint compact sets. On their union
define a map to $S^1$ by inverting $fe$ on its image and taking the
constant value $1$ on the other image. This is continuous since $fe$
is an embedding and both sets are closed. By the
[circle extension theorem](circle-extension-dimension-one.md) there
is a continuous extension $r:Y\to S^1$.

The operation $h\mapsto r h e$ is continuous for the compact-open
topologies. Take the inverse image of the complement of the
[clopen subgroup of maps admitting arguments](circle-clopen-arguments.md).
It contains $f$, since the identity of the circle has winding number
one, and misses $g$, since the constant map has argument zero. $\blacksquare$
