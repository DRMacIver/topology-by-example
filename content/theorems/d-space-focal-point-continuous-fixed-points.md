---
name: Continuous choice of least fixed points in a $d$-space
kind: general
concerns: {properties: [d-space, has-focal-point, fixed-point-property]}
status: lean
lean: TopologyByExample.DSpace.continuous_least_fixed
---
## Statement

Let $Y$ be a [$d$-space](../properties/d-space.md) with a
[focal point](../properties/has-focal-point.md), and let $X$ be any
space. If $g:X\times Y\to Y$ is continuous, then for each $x\in X$
the map $y\mapsto g(x,y)$ has a least fixed point in the
[specialisation order](../glossary/specialisation-preorder.md).
These least fixed points define a continuous map $a:X\to Y$.

## Proof

Write $u\le v$ if $u\in\overline{\{v\}}$. The focal point $p$ is
least in this order. Define continuous maps $f_n:X\to Y$ by
$$
f_0(x)=p,\qquad f_{n+1}(x)=g(x,f_n(x)).
$$
Continuity of $g$ gives monotonicity in the second variable, so
$f_n(x)$ increases with $n$. Its supremum $a(x)$ exists and lies
in the closure of the sequence by the $d$-space property.

For every open set $U\subseteq Y$,
$$
a^{-1}(U)=\bigcup_{n\ge 0} f_n^{-1}(U).
$$
Indeed, if $a(x)\in U$ then some term lies in $U$, and the converse
holds since open sets are upward closed. This proves continuity.

Fix $x$. By monotonicity $g(x,a(x))$ is an upper bound for all
terms of the sequence. On the other hand the closed set of points
$y$ with $g(x,y)\in\overline{\{a(x)\}}$ contains the sequence
and hence $a(x)$. Thus $g(x,a(x))\le a(x)$, proving equality.
Every other fixed point bounds the sequence by induction and
therefore lies above $a(x)$. $\blacksquare$
