---
property: countable-homeomorphism-group
value: false
when: [infinite-products]
status: lean
lean: TopologyByExample.AlmostDisjointMotion.MotionSpace.not_countableHomeomorphismGroup
---
Let $s_n$, $\Lambda_n$ and $Y_n$ be as in the construction of [the system and the reserved set](../results/system.md). We have $s_n\in\Lambda_{n+1}$, $s_n\ne1$, $s_n^2=1$, and $s_n$ commutes with the elements of $\Lambda_n$. Hence any two of the $s_n$ commute. For
$B\subseteq\mathbb N$ let $p^B_m$ be the product of all $s_n$ with $n\in B$ and $n<m$. Then $p^B_m\in\Lambda_m$ and $(p^B_m)^2=1$.

*The map $f_B$.* Every $x\in X$ is fixed by all but finitely many $s_n$. So $p^B_mx$ has the same value for all large $m$. Let $f_B(x)$ be this value. If $s_n$ fixes $x$ for all $n\ge N$, then $f_B(x)=p^B_Nx$. For large $m$ we have $f_B(f_B(x))=p^B_m(p^B_mx)=x$. So $f_B$ is a bijection and its own inverse.

*The map $f_B$ is a homeomorphism.* It suffices to show that $f_B(C\cup A)$ is closed for every small $C$ and every thin $A$. As shown at the end of the page on [the system and the reserved set](../results/system.md), there is $N$ such that all $s_n$ with $n\ge N$ fix the points of $C\cup E$. So $f_B(C\cup A)=p^B_N(C\cup A)$, and this set is closed, as
$p^B_N\in G$ acts as a [homeomorphism](../results/compact-sets-and-homeomorphisms.md).

*Different sets give different maps.* Let $B\ne B'$ and let $n$ be the least number that belongs to exactly one of them. Then $p^B_{n+1}$ and $p^{B'}_{n+1}$ differ by the factor $s_n\ne1$. Some $y\in Y_{n+1}$ is fixed by no element of $\Lambda_{n+1}$ except $1$, by property 2 of the
[stages](../results/stages.md), and all $s_j$ with $j\ge n+1$ fix $y$, by property 5. So $f_B(y)=p^B_{n+1}y\ne p^{B'}_{n+1}y=f_{B'}(y)$.

There are uncountably many sets $B\subseteq\mathbb N$. $\blacksquare$
