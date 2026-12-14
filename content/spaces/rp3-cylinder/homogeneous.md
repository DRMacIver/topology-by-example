---
value: false
status: lean
lean: TopologyByExample.Cylinders.realProjectiveThreeSpace
---
Write $B$ for the [real projective three-space](../real-projective-three-space/index.md), a closed $3$-manifold, and $X = B \times I$ for the cylinder.
Let $n$ be the dimension of $X$, one more than that of $B$.

For $t \in I$ let $H_t(x,s) = (x,\max(s,t))$. The map $(t,y)\mapsto H_t(y)$ is
continuous on $I \times X$, $H_0$ is the identity, and for $t>0$ the image of
$H_t$ misses every point of the lower end $B\times\{0\}$.

We show that the point $p=(x_0,\tfrac12)$, for any $x_0\in B$, behaves differently: for every
continuous map $(t,y)\mapsto F_t(y)$ from $I\times X$ to $X$ with $F_0$ the
identity, some $F_t$ with $t>0$ has $p$ in its image. Since $B$ is a manifold,
$p$ has an open neighbourhood $U$ with a homeomorphism
$\varphi\colon U\to(-2,2)^n$ such that $\varphi(p)=0$. Let
$Q=\varphi^{-1}([-1,1]^n)$, a compact set. The pairs $(t,y)\in I\times Q$ with
$F_t(y)\in U$ and $\lVert\varphi(F_t(y))-\varphi(y)\rVert_\infty<1$ form an
open subset of $I\times Q$ containing $\{0\}\times Q$, so by the tube lemma it
contains $[0,\delta)\times Q$ for some $\delta>0$. Fix $t\in(0,\delta)$ and put
$f(v)=\varphi(F_t(\varphi^{-1}(v)))$ for $v\in[-1,1]^n$. Every coordinate of
$v-f(v)$ has absolute value less than $1$, so $v\mapsto v-f(v)$ is a
continuous map of $[-1,1]^n$ into itself. By Brouwer's fixed-point theorem it
has a fixed point $v$; then $f(v)=0$, that is, $F_t(\varphi^{-1}(v))=p$.

Suppose a homeomorphism $g$ of $X$ maps $p$ to a point $q$ of the lower end.
Put $F_t=g^{-1}\circ H_t\circ g$. Then $(t,y)\mapsto F_t(y)$ is continuous,
$F_0$ is the identity, and for $t>0$ the image of $F_t$ is the image under
$g^{-1}$ of the image of $H_t$, so it misses $g^{-1}(q)=p$. This contradicts the
previous paragraph, so $X$ is not homogeneous. $\blacksquare$
