---
name: Declaring two disjoint dense sets open preserves semiregularity
kind: general
status: lean
lean: TopologyByExample.TwinDense.instSemiregularSpaceSpace
---
## Statement

Let $D_0$ and $D_1$ be disjoint dense subsets of a space $X$ such that
$R=X\setminus(D_0\cup D_1)$ is also dense. Let $X^*$ be the set $X$ with
the coarsest topology that contains the topology of $X$ and in which $D_0$
and $D_1$ are open. If $X$ is [semiregular](../properties/semiregular.md), then so is $X^*$.

## Proof

Write $\operatorname{cl}$ and $\operatorname{int}$ for closure and interior in $X$, and
$\operatorname{cl}^*$ and $\operatorname{int}^*$ for those in $X^*$. A point of $R$ has the
same neighbourhoods in both spaces, and a point of $D_i$ has the sets $U\cap D_i$ as a
neighbourhood base in $X^*$, where $U$ is an open neighbourhood in $X$. Let $U$ be an open
set of $X$ with $\operatorname{int}\operatorname{cl}U=U$.

(1) If $T\subseteq U$, then $\operatorname{int}^*\operatorname{cl}^*T\subseteq U$.
Let $y$ lie in the left-hand side. There are $i$ and an open neighbourhood $W$ of $y$ in
$X$ such that $W\cap D_i\subseteq\operatorname{cl}^*T\subseteq\operatorname{cl}U$. Since
$D_i$ is dense, $W\subseteq\operatorname{cl}(W\cap D_i)\subseteq\operatorname{cl}U$.
Hence $y\in\operatorname{int}\operatorname{cl}U=U$.

(2) If $T\subseteq D_i$, then $\operatorname{int}^*\operatorname{cl}^*T\subseteq D_i$.
The open set $D_{1-i}$ of $X^*$ misses $T$, hence misses $\operatorname{cl}^*T$. Every
neighbourhood in $X^*$ of a point of $R$ meets $D_{1-i}$. Thus the interior of
$\operatorname{cl}^*T$ meets neither $R$ nor $D_{1-i}$.

By (1) the set $U$ satisfies $\operatorname{int}^*\operatorname{cl}^*U=U$, and by (1) and (2)
so does $U\cap D_i$. As $U$ ranges over the sets with
$\operatorname{int}\operatorname{cl}U=U$, which form a base of $X$, these sets include a
neighbourhood base in $X^*$ at every point. $\blacksquare$
