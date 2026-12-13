---
value: false
status: lean
lean: TopologyByExample.CohenModifiedPlank.not_strongCollectionwise
---
Let $R$ relate $x=(a,s)$ to $y=(b,t)$ if $x=y$ or $s>b$. This is a neighbourhood of the diagonal. Off the top edge use isolated singletons, and at $e_a=(a,\omega_1)$ use a [basic rectangle](results/neighbourhoods.md) whose first coordinates are at most $a$ and whose second coordinates exceed $a$.

Suppose $S$ is a neighbourhood of the diagonal with $S\circ S\subseteq R$. For each $a$ choose a basic rectangle $U_a$ at $e_a$ with $U_a\times U_a\subseteq S$, and let $g(a)$ be the lower endpoint of its vertical interval. Choose a sequence $a_n$ with $a_{n+1}>\max\{a_n,g(a_n)\}$ and put $b=\sup_n a_n<\omega_1$. Since $e_{a_n}$ converges to $e_b$, choose $n$ with $e_{a_n}\in U_b$. Then $p=(a_n,b)$ belongs to $U_{a_n}$. Both $(p,e_{a_n})$ and $(e_{a_n},e_b)$ belong to $S$, yet $(p,e_b)\notin R$. $\blacksquare$
