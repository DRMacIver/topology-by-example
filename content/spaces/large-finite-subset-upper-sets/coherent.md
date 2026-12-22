---
value: false
status: lean
lean: TopologyByExample.FiniteSubsetOrder.Upper.not_coherent
---
## Proof

The set ${\uparrow}p$ is saturated, and it is compact, since a member of an open cover that contains $p$ contains all of it. Let $i$ be the least element of $I$, and let $K={\uparrow}(\varnothing,0)\cap{\uparrow}(\{i^-\},0)$. We show that $K$ is not compact.

For every $j\in I$ the point $q_j=(\{j^+\},3)$ belongs to $K$, since $\{j^+\}\in R$ and $\{i^-,j^+\}\in P$. We claim that $q_j$ is minimal in $K$. Suppose that $(y,b)\in K$ and $(y,b)<q_j$. Then $b<3$, and both $y$ and $y+\{i^-\}$ belong to $D_{0b}$, where $D_{00}=\{\varnothing\}$. This excludes $b=0$ and $b=1$, for which $D_{0b}$ has only one element. So $b=2$. Now $y+\{j^+\}\in D_{23}$ gives $y=\{j^+\}$, which is not in $D_{02}$, a contradiction.

The sets ${\uparrow}p$ with $p\in K$ are open and cover $K$. By minimality $q_j$ belongs to only one of them, ${\uparrow}q_j$. So every subcover contains the infinitely many distinct sets ${\uparrow}q_j=\{q_j\}$, and $K$ is not compact. $\blacksquare$
