---
value: true
status: lean
lean: TopologyByExample.LiphamGlued.DoubleArrowPlanar.paracompactSpace
---
## Proof

Let $\mathcal{U}$ be an open cover of $X$. Since $F$ is compact, finitely many members
$U_1, \dots, U_n$ of $\mathcal{U}$ cover $F$. Each contains a punctured neighbourhood of $p$, so there
is a closed ball $B$ about $p$ in $M$ with $B \setminus \{p\} \subseteq U_1$. The set
$M \setminus \{p\}$ is metrizable, hence paracompact: take a locally finite open cover $\mathcal{W}$ of
it refining the traces of $\mathcal{U}$, and let $B'$ be the closed ball about $p$ of half the radius.
Then $U_1, \dots, U_n$ together with the sets $W \setminus B'$, $W \in \mathcal{W}$, form an open cover
of $X$ refining $\mathcal{U}$. It is locally finite: the neighbourhoods of points of $F$ built from $B'$
meet no set $W \setminus B'$, and at a point of $M \setminus \{p\}$ local finiteness is that of
$\mathcal{W}$. $\blacksquare$
