---
value: false
status: lean
lean: TopologyByExample.BernsteinFort.not_kMenger
---
*A point outside $B$.* We first find $q\in\mathbb R\setminus B$ such that every neighbourhood of $q$ in $\mathbb R$
contains uncountably many points of $B$. Let $D$ be the set of all real numbers with this property. It is closed in
$\mathbb R$. By the Lindelöf property of $B\setminus D$ in the usual topology, $B\setminus D$ is countable. If
$D\subseteq B$, then $D$ would be a closed subset of $\mathbb R$ contained in $B$ and hence countable, as
$\mathbb R\setminus B$ meets every uncountable closed set. Then $B$ would be countable. But $B$ is uncountable, because
it meets each of continuum many disjoint uncountable closed sets.

*The covers.* For $n\in\mathbb N$ let $\mathcal U_n$ consist of the sets $X\setminus\{b\}$ with $b\in B$ and
$|b-q|<\frac1{n+1}$. These sets are open. Every compact set
[is countable](sigma-compact.md), so it omits some $b\in B$ with $|b-q|<\frac1{n+1}$. Thus $\mathcal U_n$ is a
$k$-cover.

*No selection.* Let $\mathcal F_n\subseteq\mathcal U_n$ be finite for each $n$, and let $K$ consist of $p$ and all points
$b$ with $X\setminus\{b\}\in\mathcal F_n$ for some $n$. We show that $K$ is compact. Let $C\subseteq B$ be closed in
$\mathbb R$. As $q\notin C$, there is $N$ such that no point $b\in C$ satisfies $|b-q|<\frac1{N+1}$. So a point of
$K\cap C$ comes from some $\mathcal F_n$ with $n<N$, and $K\cap C$ is finite. Hence every neighbourhood of $p$ contains
all but finitely many points of $K$, and $K$ is compact. No member of any $\mathcal F_n$ contains $K$.
$\blacksquare$
