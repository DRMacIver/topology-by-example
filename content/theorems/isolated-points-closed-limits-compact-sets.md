---
name: Compact sets described by closed limits of isolated points
kind: general
status: lean
lean: TopologyByExample.IsolatedLayer.compactSets
---
## Statement

Let $D$ be a set of isolated points of a space $X$. Call a point $x\in X$ a *closed limit* of a set $T\subseteq X$ if
$T\cup\{x\}$ is closed and every open set containing $x$ contains all but finitely many points of $T$. Suppose that

1. every subset of $X\setminus D$ is compact, and
2. every infinite subset of $D$ has an infinite subset with a closed limit in $X$.

Then a set $K\subseteq X$ is compact if and only if $x\in K$ whenever $x$ is a closed limit of an infinite set
$T\subseteq K\cap D$. The space $X$ is [compact](../properties/compact.md) and
[coherent](../properties/coherent.md).

## Proof

*Compact sets contain these limits.* Let $K$ be compact, and let $x$ be a closed limit of an infinite set
$T\subseteq K\cap D$. If $x\notin K$, then $K\cap(T\cup\{x\})=T$ is a closed subset of $K$, hence compact. This is
impossible, since $T$ is infinite and its points are isolated.

*Sets containing these limits are compact.* Let $K$ contain all these limits and let $\mathcal U$ be an open cover of
$K$. By (1) finitely many members of $\mathcal U$ cover $K\setminus D$. Let $W$ be their union, and suppose that
$K\setminus W$ is infinite. It is contained in $D$, so by (2) it has an infinite subset $T$ with a closed limit $x$. By
assumption $x\in K$. The point $x$ is not isolated, since all but finitely many points of $T$ lie in every open set
containing $x$. So $x\in K\setminus D\subseteq W$, and $W$ contains points of $T$, a contradiction. Thus
$K\setminus W$ is finite, and finitely many members of $\mathcal U$ cover $K$.

*Compactness and coherence.* The condition holds for $K=X$. If it holds for $K$ and for $L$, then it holds for
$K\cap L$, since an infinite subset of $K\cap L\cap D$ is a subset of both $K\cap D$ and $L\cap D$. $\blacksquare$
