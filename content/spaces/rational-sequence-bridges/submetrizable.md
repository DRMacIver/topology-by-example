---
value: true
status: lean
lean: TopologyByExample.RationalSequenceBridges.submetrizable
---
Put $G=\{(q_n,n):n\in\mathbb N\}$ in the ordinary plane. This set
is closed since distinct members have distance at least one. Map
the two sheets into $\mathbb R^4$ by
$$
\begin{aligned}
L&\longrightarrow\mathbb R^4,&
 (x,t,s)&\longmapsto(x,t,0,s),\\
P&\longrightarrow\mathbb R^4,&
 (x,t)&\longmapsto(x,t,d((x,t),G),0).
\end{aligned}
$$
Both maps are continuous. For the first, the identity from $R$ to
the usual real line is continuous since the prescribed sequences
converge there. For the second, distance to a set is continuous.
The maps agree precisely at the specified identifications, giving
a continuous injection of the joined space. Pull back the metric
along this injection. $\blacksquare$
