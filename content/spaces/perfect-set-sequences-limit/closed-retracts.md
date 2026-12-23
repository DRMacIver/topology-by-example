---
value: true
status: lean
lean: TopologyByExample.PrefixTreeEnd.closedRetracts
---
Let $r\colon X\to X$ be a retraction onto $L$.

*The set $L\cap M$ is closed in $M$.* Suppose that $p\in M\setminus L$ is in the closure of $L$. If $r(p)\in M$, then
$p$ and $r(p)$ are distinct and have disjoint open neighbourhoods $U$ and $V$ in $M$. The neighbourhood $U\cap r^{-1}(V)$ of
$p$ contains a point $z\in L$, and $z=r(z)\in U\cap V$, a contradiction. So $r(p)=\infty$, and in particular $\infty\in L$. The point $p$ is not
isolated, so $p\in C$.

Let $L'$ be the set $L\cap M$ if $p$ is none of the points $x_A$, and let $L'$ be $L\cap M$ without the terms of $s_A$ if $p=x_A$. If $p$ were
in the closure of $L'$, there would be a sequence $z_0,z_1,\dots$ in $L'$ which converges to $p$. By (2) in the description the complement of
$\{p,z_0,z_1,\dots\}$ is a neighbourhood of $\infty=r(p)$. But the points $z_k=r(z_k)$ converge to $r(p)$, a contradiction.

So $p=x_A$ for some $A$, and $p$ has an open neighbourhood $W$ in $M$ such that every point of $L\cap W$ is a term of $s_A$. Since $p$ is in the
closure of $L$, there is such a term $b\in L\cap W$. The terms of $s_A$ are distinct, and they converge to $p\ne b$, so there is an open
set $G\subseteq W$ in $M$ with $L\cap G=\{b\}$. The closed set $r^{-1}(b)$ does not contain $\infty$, because $r(\infty)=\infty$. It contains the open
set $r^{-1}(G)$, and $b\in r^{-1}(G)\cap C$. This contradicts (1).

*The set $L$ is closed.* This is now clear if $\infty\in L$. Suppose that $\infty\notin L$, so $r(\infty)\in M$. Suppose that there is
$e\in L\cap C$ with $e\ne r(\infty)$. Choose disjoint open sets $U$ and $V$ in $M$ with $e\in U$ and $r(\infty)\in V$. The closed set
$X\setminus r^{-1}(V)$ does not contain $\infty$, and it contains the open set $r^{-1}(U)$, where $e\in r^{-1}(U)\cap C$. This contradicts (1).
So $L\cap C$ has at most one point. Then $L$ contains at most one term of each sequence $s_A$, and $X\setminus L$ is open. $\blacksquare$
