---
name: Removing fixed points when a linear height increases on boundary returns
kind: general
concerns: {properties: [locally-n-euclidean, homeomorphism-fixed-point-property, fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Cone.remove_of_height
---
## Statement

Let $B$ be the closed unit ball in a finite-dimensional real normed
space $V$, and $e\colon V\to X$ an open embedding into a metric
space. Let $f\colon X\to X$ be continuous. Suppose a linear
functional $h\colon V\to\mathbb R$ of norm one takes the value
$-1$ at $a\in\partial B$, where
$$
 e(a)\notin f(e(B)),\qquad f(e(-a))\notin e(B).
$$
Assume that on the boundary,
$$
 x,y\in\partial B,\quad f(e(x))=e(y)
 \quad\Longrightarrow\quad h(x)<h(y).
$$

There is an isotopy $J_t$ of $X$ from the identity, stationary
outside $e(\operatorname{int} B)$, with
$$
 \operatorname{Fix}(J_1 f)=\operatorname{Fix}(f)\setminus e(B).
$$

## Proof

For a boundary return suppose $tx+(1-t)a=sy$ with $0\le t\le1$
and $0<s\le1$. The reverse triangle inequality gives
$|t-s|\le1-t$. Consequently
$$
 s(h(y)-h(x))=(t-s)h(x)-(1-t)\le0,
$$
contrary to the strict increase. The
[meridian test](fixed-point-meridian-return.md) applies.
$\blacksquare$
