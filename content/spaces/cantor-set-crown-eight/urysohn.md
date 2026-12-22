---
value: false
status: lean
lean: TopologyByExample.SmallCrownCantor.not_t25Space
---
Choose $x\in C$ with $s(x)=a_0$. Then $r(x,0)=a_0$ and $r(x,1)=a_2$. Let $G$ and $H$ be neighbourhoods of $(x,0)$ and $(x,1)$. There is an open neighbourhood
$U$ of $x$ in $C$ such that $G$ contains all $(y,k)$ with $y\in U$ and $r(y,k)\geq a_0$, and $H$ contains all $(y,k)$ with $y\in U$ and
$r(y,k)\geq a_2$. By density there is $w\in U\times\{0,1\}$ with $r(w)=a_1$.

Every neighbourhood of $w$ contains $\{(y,k):y\in V,\ r(y,k)\geq a_1\}$ for some nonempty open $V\subseteq U$. By density $V\times\{0,1\}$ contains points of $r^{-1}(b_1)$ and
of $r^{-1}(b_2)$. Since $b_1\geq a_1,a_0$ and $b_2\geq a_1,a_2$, these points show that the neighbourhood meets $G$ and $H$. So $w$ lies in the closures of both $G$ and
$H$, and $(x,0)$ and $(x,1)$ have no disjoint closed neighbourhoods. $\blacksquare$
