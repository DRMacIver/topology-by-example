---
value: true
status: lean
lean: inferInstance
---
*Claim: every compact set $K\subseteq X$ is contained in $C\cup\{z_{n,m}:n<N\}$ for some $N$.* Otherwise there is an
infinite set $D\subseteq K\setminus C$ that contains at most one of the points $z_{n,m}$ for each $n$. By the
[description of closed sets](index.md), all subsets of $D$ are closed in $X$. So $D$ is an infinite closed discrete
subset of the compact set $K$, which is impossible.

Let $U\subseteq X$ be nonempty and open, and suppose that $U$ lies in a compact set. By the claim there is an $N$ such
that $z_{n,m}\in U$ implies $n<N$. The set $U\cap C$ is nonempty, since $z_{n,m}\in U$ implies that $U$ meets
$F_{n,m}$. As $C$ has no isolated points, $U\cap C\setminus\{d_n:n<N\}$ is a nonempty open subset of $C$. It contains
some $d_n$, and here $n\ge N$. But then $z_{n,m}\in U$ for some $m$. This is a contradiction. $\blacksquare$
