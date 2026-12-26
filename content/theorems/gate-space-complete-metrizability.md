---
name: Polish gate spaces
kind: general
concerns:
  properties: [polish, completely-metrizable, second-countable]
status: lean
lean: TopologyByExample.GateSpace.polish
---
## Statement

Form the [gate space](../spaces/gate-space/index.md) $X(B,p)$ using
any nonempty [Polish](../properties/polish.md) parameter space $B$
and continuous $p:B\to[0,\infty)^{\mathbb N}$. Then $X(B,p)$ is
Polish.

## Proof

Write $x=p(b)$, let $r$ and $h$ denote radius and height, and let
$\lambda_i$ denote the labels before scaling. Off the trunk, where
$r>0$ and $h<1$, use the coordinates
$$
(r,h,b,w),\qquad w_i=a(h)\lambda_i,\qquad a(h)=\min\{2h,2-2h\}.
$$
These give a topological embedding. Indeed, divide the encoded height
and label coordinates by $r$ and the parameter coordinates by
$r(1-h)$, then use the inverse of the embedding of $B$ into the
Hilbert cube. The forward encoding is continuous in these coordinates.

The image is a $G_\delta$ in the Polish product
$\mathbb R^2\times B\times\mathbb R^{\mathbb N}$. First impose
$$
0<r\le1,\qquad 0\le h<1,\qquad
r\le(1+x_0)^{-1},\qquad 0\le w_i\le a(h).
$$
These are open or closed conditions. Each positive $w_i$ requires
$x_0<i$ and $r\le(1+i+x_i)^{-1}$. For $i<j$ with $w_i,w_j>0$ we
also require $x_i<j$. Each implication is a $G_\delta$ since its
antecedent is open and its conclusion is an intersection of open
or closed conditions.

Require a weight to attain $a(h)$ by imposing, for every $N\in\mathbb N$,
$$
rN>1\ \Longrightarrow\ \exists i<N\quad w_i=a(h).
$$
Each implication is closed by finiteness. Some $N$ satisfies the
antecedent, and every positive weight has $ri\le1$. At height zero
all weights vanish and any $N$ satisfying the antecedent is positive.
These conditions thus describe exactly the desired tuples. At positive
height recover the labels by dividing by $a(h)$, and at height zero
take all labels zero.

The sector off the trunk is therefore
[completely metrizable](g-delta-completely-metrizable.md). The trunk
including the apex is a compact interval. Their
[union is completely metrizable](completely-metrizable-union.md)
and the countable ambient coordinates give second countability.
$\blacksquare$
