---
name: Homeomorphisms from controlled approximate inverse sequences
kind: general
status: lean
lean: TopologyByExample.InverseApproximation.ApproximateSystem.homeomorph
references:
  - {source: nadler-continuum-theory, locator: "12.18, pp. 243–246"}
---
## Statement

Let $X$ be a compact topological space. For each $n\in\mathbb N$, let
$f_n:I\to I$ be continuous, let $g_n:X\to I$ be a continuous surjection,
and choose $r_n>0$. For $i\le n$, put
$$A_{i,n}=f_i\circ\cdots\circ f_{n-1}\circ g_n,$$
where $A_{i,i}=g_i$. Suppose that
$$|A_{i,n}(x)-A_{i,n+1}(x)|\le\frac{r_i}{2\cdot2^n}
\qquad(i\le n,\ x\in X),$$
and that for any distinct $x,y\in X$ there is $i$ with
$$|g_i(x)-g_i(y)|>2r_i.$$
Then $X$ is homeomorphic to the inverse limit of $(I,f_n)$.

## Proof

For $n<i$, set $A_{i,n}=g_i$. Each sequence $(A_{i,n})_n$ converges
uniformly to a continuous function $\varphi_i:X\to I$, because its
successive changes have a summable geometric bound. The tail estimate is
$$|A_{i,n}(x)-\varphi_i(x)|\le r_i2^{-n}.$$
For $n\ge i+1$, the equality $f_i\circ A_{i+1,n}=A_{i,n}$ holds.
Passing to limits gives $f_i\circ\varphi_{i+1}=\varphi_i$.
Consequently $\varphi(x)=(\varphi_i(x))_i$ defines a continuous map into
the inverse limit $L$.

*Injectivity.* The estimate at $n=0$ gives
$|g_i(x)-\varphi_i(x)|\le r_i$. If $\varphi(x)=\varphi(y)$, the
triangle inequality gives $|g_i(x)-g_i(y)|\le2r_i$ for every $i$.
The separation hypothesis therefore forces $x=y$.

*Surjectivity.* Fix $z\in L$ and a coordinate $i$. For every $n\ge i$,
choose $x_n$ with $g_n(x_n)=z_n$. Compatibility gives
$A_{i,n}(x_n)=z_i$, so $\varphi_i(x_n)\to z_i$. The image
$\varphi_i(X)$ is compact and hence closed in $I$, so it contains $z_i$.
The compact set $\varphi(X)\subseteq L$ is
[determined by its coordinate projections](compact-subsets-inverse-limit-projections.md).
It therefore contains $z$.

A continuous bijection from a compact space to the Hausdorff space $L$
is a homeomorphism. $\blacksquare$
