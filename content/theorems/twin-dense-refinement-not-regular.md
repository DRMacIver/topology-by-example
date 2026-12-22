---
name: Declaring two disjoint dense sets open destroys regularity
kind: general
status: lean
lean: TopologyByExample.TwinDense.not_regularSpace
---
## Statement

Let $D_0$ and $D_1$ be disjoint dense subsets of a space $X$ such that
$R=X\setminus(D_0\cup D_1)$ is also dense. Let $X^*$ be the set $X$ with
the coarsest topology that contains the topology of $X$ and in which $D_0$
and $D_1$ are open. If $X$ is nonempty, then $X^*$ is not [regular](../properties/regular.md).

## Proof

Since $X$ is nonempty and $D_1$ is dense, there is a point $x\in D_1$. Suppose that $F\subseteq D_1$ is a closed
neighbourhood of $x$ in $X^*$. There is an open neighbourhood $V$ of $x$ in $X$ with
$V\cap D_1\subseteq F$. Choose $z\in V\cap R$. The point $z$ has the same neighbourhoods
in $X$ and in $X^*$, and each of them meets $V\cap D_1$. Hence $z\in F\subseteq D_1$,
a contradiction. Thus the open set $D_1$ contains no closed neighbourhood of $x$. $\blacksquare$
