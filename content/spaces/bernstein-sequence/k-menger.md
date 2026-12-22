---
value: false
status: lean
lean: TopologyByExample.BernsteinSequence.not_kMenger
---
As for the [Bernstein–Fort space](../bernstein-fort/k-menger.md), there is a point $q\in\mathbb R\setminus B$ such that
every neighbourhood of $q$ in $\mathbb R$ contains uncountably many points of $B$.

*The covers.* For $n\in\mathbb N$ let $\mathcal U_n$ consist of the complements of the sets $\{b\}$ with $b\in B$ and
$|b-q|<\frac1{n+1}$. They are open, since the space is [T₁](t1.md). Every compact set
[is countable](sigma-compact.md), so it omits some $b\in B$ with $|b-q|<\frac1{n+1}$. Thus $\mathcal U_n$ is a $k$-cover.

*No selection.* Let $\mathcal F_n\subseteq\mathcal U_n$ be finite for each $n$, and let $K$ consist of $p$ and all points
$b$ for which the complement of $\{b\}$ belongs to some $\mathcal F_n$. Let $C\subseteq B$ be closed in $\mathbb R$. As
$q\notin C$, there is $N$ such that no $b\in C$ satisfies $|b-q|<\frac1{N+1}$. So the points of $K\cap C$ come from the
families $\mathcal F_n$ with $n<N$, and $K\cap C$ is finite. Hence every neighbourhood of $p$ contains all but finitely
many points of $K$, and $K$ is compact. No member of any $\mathcal F_n$ contains $K$. $\blacksquare$
