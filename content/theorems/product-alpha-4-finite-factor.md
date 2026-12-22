---
name: '$\alpha_4$ and finite factors'
kind: transfer
operator: product
clauses:
  - [~arg1.alpha-4, ~arg2.finite, result.alpha-4]
exchange: true
status: lean
lean: TopologyByExample.Alpha.four_prod_finite
lean_proof: "fun h1 _ ↦ TopologyByExample.Alpha.four_prod_finite h1"
---
## Statement

Suppose $X$ is [$\alpha_4$](../properties/alpha-4.md) and $Y$ is
[finite](../properties/finite.md). Then $X\times Y$ is $\alpha_4$.

The same holds with the two factors exchanged.

## Proof

Let $(S_n)$ be a sequence of countably infinite sets which converge to
$(x,y)$. As $Y$ is finite, $y$ has a least neighbourhood $M$. Let $T_n$ be
the image of $S_n\cap(X\times M)$ under the projection to $X$. As
$X\times M$ is a neighbourhood of $(x,y)$, the set
$S_n\setminus(X\times M)$ is finite. The fibres of the projection are
finite, so $T_n$ is countably infinite. It converges to $x$, because
$S_n\setminus(U\times Y)$ is finite for each neighbourhood $U$ of $x$.

As $X$ is $\alpha_4$, there is a countably infinite set
$A\subseteq\bigcup_nT_n$ which converges to $x$ and meets infinitely
many of the sets $T_n$. Let
$$B=(A\times M)\cap\bigcup_nS_n.$$
The projection maps $B$ onto $A$, so $B$ is countably infinite. If
$A$ meets $T_n$, then $B$ meets $S_n$. Every neighbourhood of $(x,y)$
contains $U\times M$ for some neighbourhood $U$ of $x$, and
$B\setminus(U\times M)\subseteq(A\setminus U)\times Y$ is finite. So
$B$ converges to $(x,y)$.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
