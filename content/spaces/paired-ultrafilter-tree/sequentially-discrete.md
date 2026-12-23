---
value: true
status: lean
lean: instance
---
We first show that every infinite set $A\subseteq T$ contains an infinite closed set. If for every $s$ only finitely many $s^\frown n$ are in $A$, then $T\setminus A$ is open, because $p$ is free, and $A$ is closed. Otherwise the set $N$ of all $n$ with $s^\frown n\in A$ is infinite for some $s$. Divide $N$ into two infinite sets. One of them, say $M$, is not in $p$. Then $\{s^\frown n:n\in M\}$ is an infinite subset of $A$. It is closed, since $\mathbb N\setminus M\in p$ and a sequence $t^\frown n$ with $t\ne s$ is not in this set.

Let $(x_n)$ converge to $x$ in $X$, and let $E$ be the set of all points of $T$ that belong to some $x_n\ne x$. If $E$ is infinite, it contains an infinite closed set $B$. No point of $E$ is an element of $x$, because different points of $X$ are disjoint sets. So $(T\setminus B)^*$ is a neighbourhood of $x$, so it contains $x_n$ for all $n\ge k$. Each element of $B$ belongs to some $x_n$, and then $n<k$. Hence $B\subseteq x_0\cup\dots\cup x_{k-1}$, and $B$ is finite, a contradiction. So $E$ is finite, and hence closed, because $T$ is [Hausdorff](t2.md). The neighbourhood $(T\setminus E)^*$ of $x$ contains almost all $x_n$, and therefore $x_n=x$ for almost all $n$. $\blacksquare$
