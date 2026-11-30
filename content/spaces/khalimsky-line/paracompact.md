---
value: true
status: lean
lean: TopologyByExample.KhalimskyLine.paracompactSpace
---
Let $\mathcal{U}$ be an open cover of the space. The family $\{U_n : n \in \mathbb{Z}\}$ is an open
cover, and it refines $\mathcal{U}$: if $n \in W \in \mathcal{U}$, then $U_n \subseteq W$, since
$U_n$ is the smallest open set containing $n$. It is
[locally finite](../../properties/countably-paracompact.md): every $U_m$ lies within distance $1$
of $m$, so $U_m$ meets $U_n$ only if $|m - n| \le 2$, and the neighbourhood $U_m$ of $m$ meets at
most five members of the family. So the space is paracompact. $\blacksquare$
