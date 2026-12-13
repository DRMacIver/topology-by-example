---
value: false
status: lean
lean: TopologyByExample.BingSupport.michael_not_tight
---
## Proof

Let $A$ be the set of points of finite support. Every basic neighbourhood
of $x_0$ meets $A$, since one may keep the finitely many specified coordinates
and put zero elsewhere. For every $q\subseteq\mathbb R$ containing zero,
some neighbourhood of $x_0$ forces $q$ into the support.

There are uncountably many such $q$, including all sets $\{0,r\}$ for
$r\in\mathbb R$. For any countable $C\subseteq A$, the union of the supports of
its points is countable. Choosing $q$ outside this union gives a neighbourhood
of $x_0$ missing $C$, although $x_0\in\overline A$. $\blacksquare$
