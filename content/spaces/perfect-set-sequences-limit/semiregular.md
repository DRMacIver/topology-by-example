---
value: true
status: lean
lean: TopologyByExample.PrefixTreeEnd.semiregularSpace
---
It is enough to find, for every point $x$ and every open set $U$ containing $x$, an open set $V$ with $x\in V$ and
$\operatorname{int}\overline V\subseteq U$, because $\operatorname{int}\overline V$ is regular open.

Let $x\in M$. Choose $e\in C$ with $e\ne x$, and a closed neighbourhood $K$ of $x$ in $M$ with $K\subseteq U\setminus\{e\}$. Let $V$ be the
interior of $K$ in $M$. Then $\overline V\subseteq K\cup\{\infty\}$. If $\infty$ were in $\operatorname{int}\overline V$, then the closed set
$X\setminus\operatorname{int}\overline V$ would not contain $\infty$, but it would contain the open subset $M\setminus K$ of $M$, and
$e\in M\setminus K$. This contradicts (1) in the description. So $\operatorname{int}\overline V\subseteq K\subseteq U$.

Let $x=\infty$. The set $T=C\setminus U$ is closed in $C$. Let $V=U\setminus T^{*}$, with the closed set $T^{*}$ of the definition. Then
$V\cap M$ is open in $M$. Since $T^{*}\cap C=T$ is disjoint from $U$, the sets $V$ and $U$ contain the same points of $C$, so $V$ is
open in $X$. Let $w\in\operatorname{int}\overline V$. If $w$ is a finite word, then it is isolated, so $w\in V\subseteq U$. Suppose that
$w\in T$. Then $\operatorname{int}\overline V$ contains some $w|n$, since these words converge to $w$. As $w|n$ is isolated, it is in $V$.
But $w|n\in T^{*}$, which is a contradiction. So $\operatorname{int}\overline V\subseteq U$. $\blacksquare$
