---
value: true
status: lean
lean: TopologyByExample.FiniteCosingletonScott.scott
---
Every open set is upward closed for inclusion. If $A\not\subseteq B$ and
$n\in A\setminus B$, then $U_{\{n\}}$ separates $A$ from $B$. Thus inclusion
is the specialisation order.

If a nonempty directed family $\mathcal D$ has supremum $A$, then
$A=\bigcup\mathcal D$. Indeed, $A$ contains the union. If $n\in A$ belonged
to no member of $\mathcal D$, then $\mathbb N\setminus\{n\}$ would be an
upper bound missing $n$. Whenever $A\in U_F$, directedness now gives a
single member of $\mathcal D$ containing all of $F$. Thus the basic sets are
Scott open.

Conversely, each point $A$ is the supremum of the nonempty directed family
of its finite subsets. A Scott-open neighbourhood of $A$ contains one of
these subsets $F$ and hence includes $U_F$. $\blacksquare$
