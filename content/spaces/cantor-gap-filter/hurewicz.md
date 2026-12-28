---
value: false
status: lean
lean: TopologyByExample.GapFilter.CantorExample.not_hurewicz
---
Put $U_i=\{A\in\mathcal F:i\in A\}$. Each $U_i$ is clopen. For each
$n$ the family $\{U_i:i\ge n\}$ covers $\mathcal F$, since every
member of the filter meets the cofinite tail $[n,\infty)$.

Given finite selections, let $h(n)$ be the largest index chosen from
the $n$th cover, or zero if nothing was chosen. There is a member
$A\in\mathcal F$ disjoint from $[n,h(n)]$ for arbitrarily large $n$.
The corresponding selections all miss $A$, so the selections fail
to cover every point eventually. $\blacksquare$
