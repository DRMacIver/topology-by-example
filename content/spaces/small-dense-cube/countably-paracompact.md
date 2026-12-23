---
value: false
status: lean
lean: TopologyByExample.SmallDenseCube.not_countablyParacompactSpace
---
Fix distinct reals $r_a$ for $a<\omega_1$. For $b<a<\omega_1$ let
$$
x_a(s)=s(r_a,0),\qquad y_{ab}(s)=s(r_a,0)+s(r_a,1)+s(r_b,1)\pmod 2 .
$$
The function $x_a$ is [twisted](index.md) over $(\{r_a\},0)$ and $y_{ab}$ is twisted over $(\{r_a,r_b\},1)$, so these are points of $D$. The point $y_{ab}$ determines $a$ and $b$: the only pair with second entry $0$ on which it depends is $(r_a,0)$, and the pairs with second entry $1$ are $(r_a,1)$ and $(r_b,1)$.

**Every set of points $y_{ab}$ is closed in $D$.** Let $h\in D$, and let $H$ be a finite set of reals such that $h(s)$ depends only on the values of $s$ on $H\times\mathbb N$. Let $s\in C$ be the function with all values $0$, and for $i\in\{0,1\}$ let $t_i\in C$ have the value $1$ exactly at the pairs $(r,i)$ with $r\notin H$. Then $h(t_0)=h(t_1)=h(s)$. Let $y_{ab}$ agree with $h$ at $s$, $t_0$ and $t_1$. Then $y_{ab}(t_0)=y_{ab}(s)$, so $r_a\in H$. Moreover $y_{ab}(t_1)=y_{ab}(s)$, so $r_b\in H$ as well. So $h$ has a neighbourhood that contains only finitely many of the points $y_{ab}$. Since points are closed, this proves the claim.

For each $a$ choose an injection $e_a\colon\{b:b<a\}\to\mathbb N$, and let $P_m$ be the set of the $y_{ab}$ with $e_a(b)\ge m$. The sets $P_m$ are closed and decreasing, and their intersection is empty. Suppose that $D$ is countably paracompact. The complements of the sets $P_m$ form a countable open cover, so they have a locally finite open refinement $\mathcal V$. Let $G_m$ be the union of the members of $\mathcal V$ that meet $P_m$. Then $P_m\subseteq G_m$. Every point has a neighbourhood that meets only finitely many members of $\mathcal V$. Each of these is disjoint from some $P_k$, and so from all later ones. For large $m$ this neighbourhood is therefore disjoint from $G_m$. So $\bigcap_m\overline{G_m}=\varnothing$.

By the result on [closures of open sets](results/closures-of-open-sets.md) there is a countable set $J\subseteq C$ that has the property stated there for all $G_m$, the union of one such set for each $m$. For a finite set $S\subseteq J$ and $a<\omega_1$ let $B_S(a)$ be the set of the $b<a$ with $s(r_b,1)=s(r_a,1)$ for all $s\in S$. We claim that for a fixed $S$ the set $B_S(a)$ is finite for only countably many $a$. Assign to each such $a$ the values $s(r_a,1)$ for $s\in S$ and the number $|B_S(a)|$. If $a'<a$ have the same values, then $B_S(a')\cup\{a'\}\subseteq B_S(a)$, so the numbers differ. Hence the assignment is injective, and it takes values in a countable set.

There are only countably many finite sets $S\subseteq J$. So there is $a<\omega_1$ such that $B_S(a)$ is infinite for all finite $S\subseteq J$. Let $m\in\mathbb N$ and let $S\subseteq J$ be finite. There is $b\in B_S(a)$ with $e_a(b)\ge m$. Then $y_{ab}\in P_m\subseteq G_m$, and $y_{ab}(s)=x_a(s)$ for all $s\in S$. Hence $x_a\in\overline{G_m}$. This holds for all $m$, a contradiction. $\blacksquare$
