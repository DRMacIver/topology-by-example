---
value: false
status: lean
lean: TopologyByExample.CountableSupportTop.not_wellFiltered
---
Let $e=\varnothing\in J$. Take the family of $U_F$ for all finite
$F\subseteq J\setminus\{e\}$. Each $U_F$ is saturated since it is open.
It is compact since every open set containing the point $F$ contains
[all of $U_F$](results/order.md). The family is filtered because
$U_F\cap U_G=U_{F\cup G}$.

Only the full support contains the uncountable set $J\setminus\{e\}$,
so the intersection is $\{J\}\subseteq U_{\{e\}}$. Yet no $U_F$ in
the family lies in $U_{\{e\}}$, since $F$ itself omits $e$.
$\blacksquare$
