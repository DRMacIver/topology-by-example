---
property: extremally-disconnected
when: [branching]
value: false
status: lean
lean: TopologyByExample.Layered.value_not_extremallyDisconnected
---
Let $p$ lie below the incompatible elements $q$ and $r$. Let $C$ be the closure of the open set $X_{\ge q}$, and let $x\in X_p$. As $p\le q$, we have $x\in C$. If $C$ were open, it would contain $U\cap X_{\ge p}$ for an open neighbourhood
$U$ of $x$ in $X$, and hence a point of $X_r$. The neighbourhood $X_{\ge r}$ of this point would meet $X_{\ge q}$, so $q$ and $r$ would be compatible. $\blacksquare$
