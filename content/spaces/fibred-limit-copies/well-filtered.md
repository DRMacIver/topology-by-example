---
value: true
status: lean
lean: inferInstance
---
Let $\rho\colon X\to\{0,\dots,4\}$ be the function with $\rho(p)=4$ and, for all $n\in\mathbb N$, $y\in J$ and
$a\in\mathbb R$,
$$ \rho(\infty,n)=3,\quad\rho(y,n)=2,\quad\rho(t_y,n)=1,\quad\rho(\ell_{y,a},n)=0. $$

*Claim: if $A\subseteq X$ is compact and $\rho\le r$ on $A$, then only finitely many points of $A$ have $\rho=r$.* This is
clear if $p\in A$. Let $p\notin A$. The sets $S\times\{0,\dots,m\}$ are open in $X$ and increase with $m$, so $A$ lies in
one of them. So it suffices to consider a compact set $B\subseteq S$ with the corresponding values. This is clear if
$\infty\in B$. Otherwise $B$ meets only finitely many fibres by the
[description of compact subsets](index.md) of $S$. This proves the claim for $r\ge1$, since a fibre contains only one point
with each of the values $1$ and $2$. If $r=0$, then $B$ contains no point $t_y$, so each $L_y\cap B$ is finite, and $B$ is
finite.

*Filtered families.* Let $\mathcal K$ be a filtered family of compact subsets of $X$, and let $U$ be an open set with
$\bigcap\mathcal K\subseteq U$. For every finite $E\subseteq X\setminus U$ some member of $\mathcal K$ misses $E$, since
each point of $E$ is missing from some member and $\mathcal K$ is filtered. Suppose that no member of $\mathcal K$ is
contained in $U$. Choose $A\in\mathcal K$ such that the maximum $r$ of $\rho$ on $A\setminus U$ is as small as possible.
The set $A\setminus U$ is compact. By the claim the set $E$ of its points with $\rho=r$ is finite. Choose
$B\in\mathcal K$ that misses $E$ and $C\in\mathcal K$ with $C\subseteq A\cap B$. Then $\rho<r$ on $C\setminus U$. This
contradicts the choice of $A$. $\blacksquare$
