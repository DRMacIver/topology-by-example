---
name: 'Closed discrete layers from relatively open σ-discrete pieces'
kind: general
concerns:
  properties: [symmetrizable, sigma-discrete, sigma-closed-discrete]
status: lean
lean: TopologyByExample.Develop.Symmetrizable.of_scatteredBy_layers
---
## Statement

Let $X$ be [symmetrizable](../properties/symmetrizable.md).
If every nonempty closed subspace has a nonempty relatively open
[$\sigma$-discrete](../properties/sigma-discrete.md) subspace, then
$X$ is [$\sigma$-closed-discrete](../properties/sigma-closed-discrete.md).

## Proof

Choose [open sets $V_i$ and an assignment $a$](sigma-discrete-open-assignments.md)
and cover each fibre $a^{-1}\{i\}$ by discrete sets $D_{i,m}$
for $m\in\mathbb N$. Use decreasing balls $B_n(x)$ of a symmetric
distance, with radii tending to zero independent of $x$. Put
$$
E_{m,n}=\{x\in X:x\in D_{a(x),m},\ B_n(x)\subseteq V_{a(x)},
 \ B_n(x)\cap\overline{D_{a(x),m}}\subseteq\{x\}\}.
$$
These sets cover $X$. Indeed, $X$ is $T_1$ since a ball about any
point can exclude any other given point. Thus an open set isolating
$x$ in a discrete layer also isolates it in the closure of that layer.
Intersect this open set with $V_{a(x)}$ and take a ball at $x$ inside
the intersection.

Fix $m,n$ and $y\in X$. Choose $k\ge n$ with $B_k(y)\subseteq V_{a(y)}$,
also requiring $B_k(y)$ to miss $D_{a(y),m}$ when $y$ is outside
its closure. For $x\in B_k(y)\cap E_{m,n}$, symmetry gives
$y\in B_n(x)\subseteq V_{a(x)}$. Since $x\in V_{a(y)}$ we have
$a(x)=a(y)$. The choice of $k$ then puts $y$ in
$\overline{D_{a(x),m}}$, forcing $y=x$.

Every subset of $E_{m,n}$ is therefore closed. Each point outside it
has a ball disjoint from it, so its complement is open. This proves
that each $E_{m,n}$ is closed and discrete. $\blacksquare$
