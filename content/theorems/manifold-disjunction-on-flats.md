---
name: Separating compact subsets of affine flats in two charts
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.FixedPointIndex.move_off_flats
---
## Statement

Let $X$ be a metric space and $e,f\colon\mathbb R^m\to X$ open
embeddings, with $m\ge4$. Let $K,L\subseteq\mathbb R^m$ be
[compact](../properties/compact.md), each contained in a finite
union of affine subspaces of dimension at most $k$ and $\ell$,
respectively. Suppose $k+\ell<m$.

Given an open set $O$ containing $e(K)\cap f(L)$ and
$\varepsilon>0$, there is an isotopy $H_t$ of $X$ from the identity
such that
$$
H_1(e(K))\cap f(L)=\varnothing,\qquad
H_t(x)=x\quad(x\notin O),\qquad
d(H_t(x),x)<\varepsilon\quad(x\in X).
$$
Each $H_t$ is a homeomorphism and both $H_t(x)$ and $H_t^{-1}(x)$
are continuous in $(t,x)$.

## Proof

By exchanging the two sets and inverting the isotopy if necessary,
we may assume $k\le\ell$. In particular $2k<m$. We first give the
argument when $2k+1<m$. We then use its case $k=1$ to handle the
extra intersections possible when $2k+1=m$.

If the two sets are disjoint, take the identity. Otherwise take a compact neighbourhood $C$ in $K$ of $K\cap e^{-1}(f(L))$
with $e(C)\subseteq O\cap f(\mathbb R^m)$. The image under $e$ of
$K\setminus\operatorname{int}_K C$ and the obstacle $J=f(L)$
are disjoint compact sets. By decreasing $\varepsilon$ we can
therefore work with $C$ in place of $K$.

*Choosing the size of a step.* Use the maximum norm and choose
a compact neighbourhood $D$ of $C$ in $\mathbb R^m$ with
$e(D)\subseteq O$. Fix $\tau>0$ with $m\tau<\varepsilon$.
Take $a>0$ so small that $D$ contains the closed $4a$-neighbourhood
of $C$ and points of $D$ at distance at most $2a$ have images
under $e$ at distance less than $\tau/2$.

A coordinate isotopy fixed off $D$ with displacement at most $2a$
extends through $e$ by the identity to one on $X$ with displacement
less than $\tau/2$. Indeed it preserves $D$, and the formulas
for the maps and inverses agree on the overlap of the open sets
$e(\mathbb R^m)$ and $X\setminus e(D)$.

*Choosing a disjoint target.* We seek a continuous
$b\colon\mathbb R^m\to\mathbb R^m$ satisfying
$$
\|b(x)\|<a,\qquad e(x+b(x))\notin J\qquad(x\in C)
$$
whose graph over $C$ lies in finitely many affine subspaces of
dimension at most $k$.

We use the fact that continuous maps on $C$ can be uniformly
approximated by global continuous maps that select pointwise among
finitely many affine formulas. Indeed, for each scalar component
$g$ and error $\delta>0$, take $N>0$ so large that
$g(y)+N\|x-y\|>g(x)-\delta$ for all $x,y\in C$. This follows from
uniform continuity for nearby points and boundedness for the rest.
At $x=y$ the same expression is below $g(x)+\delta$. By compactness
one can take a minimum over finitely many $y$ to obtain the desired
approximation. In the maximum norm the expression for each $y$
already selects among finitely many affine formulas.

First approximate $f^{-1}e$ on $C$. The image lies in a finite
union of affine subspaces of dimension at most $k$. Translate the
approximation slightly to miss $L$. The forbidden translations lie
in finitely many affine subspaces of dimension at most $k+\ell<m$,
obtained by subtracting the supporting subspaces. For sufficiently
small errors the translated approximation lies in $f^{-1}(e(\mathbb R^m))$
and composing with $e^{-1}f$ gives a map $q$ as close to the identity
on $C$ as desired. Now approximate $q(x)-x$ by the same method to
obtain $b$. The strict displacement and avoidance conditions persist
by compactness. Each affine formula gives a graph of dimension at most
$k$ over each supporting affine subspace of $C$.

*Changing coordinates.* Apply the
[mixed projection theorem](finite-flat-mixed-projections.md) with
$K$ there equal to $C$ and a small parameter $\eta$. Write
$$
M_i(x)=Ex+(b_0(x),\ldots,b_{i-1}(x),0,\ldots,0),
\qquad e'=eE^{-1},\qquad D'=E(D).
$$
We have $e'M_0=e$ and $e'M_m(x)=e(x+E^{-1}b(x))$. Since
$\|E^{-1}-I\|\le2\eta$, choosing $\eta$ sufficiently small
ensures $e'M_m(C)\cap J=\varnothing$. A motion in the new
coordinates of displacement at most $a$ fixed off $D'$ extends
through $e'$ with displacement less than $\tau/2$ by the bound
$\|E^{-1}\|\le2$. The closed $a$-neighbourhood of each $M_i(C)$
lies in $D'$ since $\|M_i(x)-Ex\|\le a$.

*Working backwards.* Suppose an isotopy $S_t$ fixed off $O$ with
displacement at most $(m-i-1)\tau$ carries $e'M_{i+1}(C)$ off $J$
at its endpoint. For $i=m-1$ take the identity. Pull back the
obstacle to $J'=S_1^{-1}(J)$, still carried by the original $\ell$-flats
in the chart $S_1^{-1}f$.

The families $M_i$ and $M_{i+1}$ agree outside coordinate $i$.
Their common projection omitting that coordinate is injective when
$2k+1<m$. Thus the only vertical intervals between points of
$M_{i+1}(C)$ on one coordinate line are singletons. Apply
[vertical placement](monotone-fibre-placement.md), taking the other
coordinates as the base, to move $M_i(C)$ into the open set
$$
(\mathbb R^m\setminus D')\cup (e')^{-1}(X\setminus J').
$$
The prescribed change is bounded by $a$. The isotopy fixes the
complement of $D'$ and the moved points lie in $D'$. Its extension
through $e'$ therefore moves $e'M_i(C)$ off $J'$ at the endpoint.
Follow this extension by $S_t$ to obtain the induction step with
displacement at most $(m-i)\tau$. At $i=0$ this proves the result.

*The case $2k+1=m$.* Here $k=\ell\ge2$. There are only finitely
many coordinate lines containing the targets of two distinct
parameters with the same projection. Intersect their union with
$D'$ to form a compact set $T$. Since $1+\ell<m$ and $3<m$,
the case already proved gives an arbitrarily small isotopy $R_t$
fixed off $O$ carrying $e'(T)$ off $J'$ at its endpoint. Choose
its displacement less than $\tau/2$ and small enough to keep
$R_1e'M_{i+1}(C)$ disjoint from $J'$.

Use the same vertical placement with $R_1^{-1}(J')$ in place of
$J'$. Every required interval lies in the resulting open set.
Indeed a singleton at a target point is covered by the preceding
disjointness, and on each exceptional line the portion in $D'$ is
in $T$. Follow the extended motion by $R_t$ and then by $S_t$.
The two new motions together have displacement less than $\tau$,
so the induction and its bound still hold. $\blacksquare$
