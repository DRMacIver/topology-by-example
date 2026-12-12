---
value: false
status: lean
lean: TopologyByExample.BingSupport.h_not_tight
---
## Proof

Put $F(y)=\{q:y(q)\text{ is odd}\}$ and let $A$ consist of the points with
$F(y)$ finite. Every spike at $x_0$ meets $A$. Take a constant even function
above the required bound and add one on the finitely many specified coordinates
containing zero. For each $q\subseteq\mathbb R$ containing zero, some spike
at $x_0$ forces $q\in F(y)$ for all its points $y$.

There are uncountably many such $q$, including all sets $\{0,r\}$ for
$r\in\mathbb R$. For any countable $C\subseteq A$, the union of the sets $F(y)$ for $y\in C$ is countable. Choosing $q$ outside this union gives a neighbourhood
of $x_0$ missing $C$, although $x_0\in\overline A$. $\blacksquare$
