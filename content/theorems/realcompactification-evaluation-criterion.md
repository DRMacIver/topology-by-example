---
name: Identifying a realcompactification by real functions
kind: general
status: lean
lean: TopologyByExample.HewittRealcompactification.homeomorph
---
## Statement

Let $X$ be a dense subspace of a realcompact space $Y$. Suppose every continuous $f:X\to\mathbb R$ extends continuously to $Y$. Then $Y$ is homeomorphic to the closure of the evaluation image
$$
e_X(X)\subseteq\mathbb R^{C(X,\mathbb R)},
\qquad e_X(x)(f)=f(x),
$$
by a homeomorphism sending each $x\in X$ to $e_X(x)$.

## Proof

Choose an extension $E(f)$ of each $f\in C(X,\mathbb R)$ and define
$F(y)(f)=E(f)(y)$. The map $F:Y\to P=\mathbb R^{C(X,\mathbb R)}$ is continuous and agrees with $e_X$ on $X$.

Restriction of real functions from $Y$ to $X$ gives a continuous coordinate map
$R:P\to Q=\mathbb R^{C(Y,\mathbb R)}$. Density forces $E(g|_X)=g$ for every continuous $g:Y\to\mathbb R$, so $R\circ F=e_Y$. The real evaluation map $e_Y$ is a closed embedding because $Y$ is realcompact. Consequently $F$ is an embedding, with inverse $e_Y^{-1}\circ R$ on its image.

The set $A=R^{-1}(e_Y(Y))$ is closed in $P$. On $A$, the map $J=e_Y^{-1}\circ R$ is continuous. The image $F(Y)$ is exactly the set of $z\in A$ satisfying $F(J(z))=z$. This is closed in $A$, since $P$ is Hausdorff, and hence closed in $P$.

Finally, continuity and density give $F(Y)\subseteq\overline{e_X(X)}$, while closedness and $e_X(X)\subseteq F(Y)$ give the reverse inclusion. Restricting $F$ to this common image gives the required homeomorphism. $\blacksquare$
