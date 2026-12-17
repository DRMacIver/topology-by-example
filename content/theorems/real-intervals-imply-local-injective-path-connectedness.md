---
name: Real intervals give local injective path connectedness in the order topology
kind: general
concerns: {properties: [locally-injectively-path-connected, linearly-orderable]}
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_of_intervals
---
## Statement

Let $X$ have the order topology of a linear order. If every closed interval
$[a, b]$ with $a < b$ is homeomorphic to $I = [0, 1]$, then $X$ is
[locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

The open order-convex subsets of $X$ form a base for the order topology, since
the subbasic rays $\{z \in X : z < b\}$ and $\{z \in X : a < z\}$ are
order-convex and finite intersections of order-convex sets are order-convex.
It therefore suffices to show that every open order-convex set $V \subseteq X$
is injectively path connected.

Let $x, y \in V$ be distinct. Suppose first that $x < y$. Because $V$ is
order-convex, $[x, y] \subseteq V$. By hypothesis, there is a homeomorphism
$\varphi : [x, y] \to I$; since $x \ne y$, we have $\varphi(x) \ne \varphi(y)$.
The linear map $\ell : I \to I$ given by
$\ell(t) = (1 - t)\varphi(x) + t\varphi(y)$ is a continuous injection from
$\varphi(x)$ to $\varphi(y)$. Composing $\ell$ with $\varphi^{-1}$ and the
inclusion $[x, y] \hookrightarrow V$ gives an injective continuous path in $V$
from $x$ to $y$. If instead $y < x$, reversing the injective path from $y$ to
$x$ via $t \mapsto 1 - t$ yields an injective continuous path from $x$ to $y$.
Thus $V$ is injectively path connected. $\blacksquare$
