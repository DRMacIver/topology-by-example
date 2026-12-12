---
name: A well-filtered pointwise function space on a nonempty domain has a well-filtered target
kind: transfer
operator: pointwise-function-space
conditions: [arg1.nonempty]
clauses:
  - [~result.well-filtered, arg2.well-filtered]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.reflectWellFilteredSpace
---
## Statement

If $X$ is nonempty and the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [well-filtered](../properties/well-filtered.md), then
$Y$ is well-filtered.

## Proof

Fix $x\in X$. Let $s$ send each point of $Y$ to the corresponding
constant map, and let $r$ be evaluation at $x$. Both maps are continuous
and $rs$ is the identity.

Let $\mathcal K$ be a filtered family of compact saturated subsets of
$Y$ with intersection contained in an open set $U$. For each
$K\in\mathcal K$ let $L_K$ be the saturation of $s(K)$. It is compact
since any finite collection of open sets covering $s(K)$ also covers
its saturation. Moreover $L_K\subseteq r^{-1}(K)$ since $r^{-1}(K)$
is saturated and contains $s(K)$. Thus the $L_K$ form a filtered family
of compact saturated sets with intersection contained in $r^{-1}(U)$.
Some $L_K$ lies in $r^{-1}(U)$ by well-filteredness, so $K\subseteq U$.
$\blacksquare$
