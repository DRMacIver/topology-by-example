---
value: true
status: lean
lean: TopologyByExample.ArensFortTriangle.closedRetracts
---
Let $f:X\to X$ be continuous, let $A=f(X)$, and suppose that $f$ fixes every point of $A$. We show that $A$ is closed.

*Fixed limits.* Let $T\subseteq A\cap E$ be infinite, and suppose that $T$ converges to $x$ and that $T\cup\{x\}$ is
closed. Then $f(x)=x$. Indeed, $T=f(T)$ converges to $f(x)$. If $f(x)\ne x$, then $f(x)\notin T$, because $f(x)$ is not
isolated, so the complement of $T\cup\{x\}$ is an open set containing $f(x)$ and missing $T$, a contradiction. The sets
described in the [definition of the space](index.md) give two cases.

1. If $A$ contains infinitely many points of one column of $E_i$, then $f(q_i)=q_i$.
2. If $A$ meets infinitely many columns of $E_i$, then $f(q_{i+1})=q_{i+1}$. For this, choose one point of $A$ in
   each of infinitely many columns.

*The points $q_i$.* Suppose that $q_i\notin A$. Then $f(q_i)\ne q_i$. By (1), $A$ contains only finitely many points
of each column of $E_i$, and by (2), it meets only finitely many columns of $E_{i-1}$. So $X\setminus A$ is a
neighbourhood of $q_i$.

*The point $p$.* Suppose that $p\notin A$ and that $X\setminus A$ is not a neighbourhood of $p$. Then for some $i$
there are infinitely many columns of $E_i$ that meet $A$ in infinite sets. By (1) and (2), $f$ fixes $q_i$ and
$q_{i+1}$. Let $y=f(p)$, so $y\in A$ and $y\ne p$. Let $U$ be an open set containing $y$. Since $f^{-1}(U)$ is a
neighbourhood of $p$, it contains almost all points of almost all columns of $E_i$. As $f$ fixes the points of $A$,
infinitely many points of $A\cap E_i$ lie in $U$. So $y$ is not isolated. Also $y\ne q_{i+2}$, since $q_{i+2}$ has an
open neighbourhood that misses $E_i$. Two cases remain. In both, for $k\in\mathbb N$ let $W_k$ consist of $q_{i+1}$,
the set $E_{i+1}$ and the points $(i,a,c)$ with $a\ge k$. This is an open set.

*The case $f(p)=q_i$.* Consider the columns of $E_{i+1}$. Since $f(q_{i+1})=q_{i+1}$, for all $n$ and $k$ the set $W_k$
contains $f(i+1,n,m)$ for almost all $m$. So for given $n$ and $a$ only finitely many points $(i,a,c)$ are of the form
$f(i+1,n,m)$. Let $V$ consist of $q_i$, the set $E_{i-1}$ and those points $(i,a,c)$ that are not of the form
$f(i+1,n,m)$ with $n\le a$. Then $V$ is open and contains $f(p)$. So there is a column $n$ of $E_{i+1}$ such that
$f(i+1,n,m)\in V$ for almost all $m$. For almost all $m$ we also have $f(i+1,n,m)\in W_n$. Since
$V\cap W_n\subseteq E_i$, we get $f(i+1,n,m)=(i,a,c)$ with $a\ge n$. This contradicts the definition of $V$.

*The case $f(p)=q_{i+1}$.* Consider $E_{i-1}$. For each $k$ the set $f^{-1}(W_k)$ is a neighbourhood of $p$, so there
is $N_k$ such that $f(i-1,n,m)\in W_k$ for all $n\ge N_k$ and almost all $m$. For each $n$ choose $s(n)$ such that
$f(i-1,n,s(n))\in W_k$ for all $k\le n$ with $N_k\le n$. Then for every $k$ the points $f(i-1,n,s(n))$ lie in $W_k$
for almost all $n$. In particular, for given $a$ only finitely many points $(i,a,c)$ are of the form $f(i-1,n,s(n))$.
Let $V$ consist of $q_i$, the set $E_{i-1}$ and the points $(i,a,c)$ that are not of this form. Then $V$ is open and
contains $q_i=f(q_i)$. So $f^{-1}(V)$ contains almost all columns of $E_{i-1}$, and $f(i-1,n,s(n))\in V\cap W_0$ for
almost all $n$. Since $V\cap W_0\subseteq E_i$, this contradicts the definition of $V$.

Hence $X\setminus A$ is a neighbourhood of each of its points. $\blacksquare$
