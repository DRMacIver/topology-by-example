---
name: Products of circles have torsion-free homology
kind: general
concerns: {properties: [torsion-free-homology]}
status: lean
lean: TopologyByExample.TorusCompression.torsionFreeHomology
---
## Statement

For every set $I$, the product $T^I$ of copies of the [circle](../spaces/circle/index.md)
$T$ has [torsion-free integral singular homology](../properties/torsion-free-homology.md).

## Proof

First consider a product $T\times Y$. Cover $T$ by two punctured circles
with different punctures. Both are contractible, and their intersection
consists of two contractible arcs. After taking products with $Y$,
projection onto $Y$ identifies the Mayer–Vietoris map in degree $j$ with
$$
H_j(Y)^2 \longrightarrow H_j(Y)^2,\qquad (a,b)\longmapsto(a+b,-a-b).
$$
Its kernel and cokernel are both isomorphic to $H_j(Y)$. Hence for $n>0$
we have a short exact sequence
$$
0\longrightarrow H_n(Y)\longrightarrow H_n(T\times Y)
\longrightarrow H_{n-1}(Y)\longrightarrow 0.
$$
An extension of torsion-free groups is torsion-free, and degree zero
homology is always free abelian. Induction from a point proves the
statement for finite products.

Now take $x\in H_n(T^I)$ with $n>0$. We will find a projection
$p:T^I\to T^r$ onto finitely many coordinates and a continuous
homomorphism $g:T^r\to T^I$ such that $g_*p_*x=x$. This suffices
because if $x$ is torsion, the finite case gives $p_*x=0$.

Represent $x$ by a finite cycle $z$. Write $e(t)=\exp(it)$, also applied
coordinatewise. For each simplex $s$ of $z$ and each of its faces choose
a continuous real lift $u_s$ with $e(u_s)=s$, using the same lift whenever
the same simplex occurs twice. Such lifts exist by lifting each coordinate
separately on the contractible simplex. For a face inclusion $\delta$,
$$
u_s\circ\delta-u_{s\circ\delta}=2\pi d_{s,\delta}
$$
for a constant vector $d_{s,\delta}\in\mathbb Z^I$, since the face
is connected and each coordinate of the difference lies in $2\pi\mathbb Z$.

List the finitely many vectors as $d_1,\ldots,d_m$. For each $i\in I$ form
the row $v_i=(d_1(i),\ldots,d_m(i))\in\mathbb Z^m$. The subgroup these
rows generate is finitely generated, so finitely many of the rows themselves
generate it. Indeed, each member of a finite generating set is an integer
combination of finitely many rows. Write
$$
v_i=\sum_{k=1}^r a_{ik}v_{j_k},\qquad a_{ik}\in\mathbb Z.
$$
Let $p$ keep coordinates $j_1,\ldots,j_r$ and put
$g(w)_i=\prod_k w_k^{a_{ik}}$. The corresponding real linear map
$B:\mathbb R^I\to\mathbb R^I$ given by
$(Bu)_i=\sum_k a_{ik}u_{j_k}$ fixes every $d_l$ and satisfies
$e(Bu)=g(p(e(u)))$.

Consequently $w_s=u_s-Bu_s$ agrees exactly with the chosen $w_{s\circ\delta}$
on every face. Replacing each simplex $s$ of $z$ by $(s,w_s)$ gives a cycle
in $T^I\times\mathbb R^I$, since every cancellation of faces still holds.
The maps
$$
(y,w)\longmapsto y/e(tw),\qquad 0\leq t\leq 1,
$$
form a homotopy. At $t=0$ this cycle maps to $z$, and at $t=1$ it maps
to the image of $z$ under $g\circ p$. The two images represent the same
homology class, as required. $\blacksquare$
