---
value: true
status: lean
lean: TopologyByExample.CofiniteSpines.paracompact
---
Given an open cover, choose a member $U$ containing $p$. For each
$x$, choose $N_x$ such that $U$ contains all of $L_{x,n}$ whenever
$n\ge N_x$. Put
$$
V_x=\bigcup_{n\le N_x}L_{x,n}\ \cup\
  (L_{x,N_x+1}\setminus\{a_{x,N_x+1}\}).
$$
Omitting the final distinguished point makes $V_x$ open without
requiring any points of the next layer.

The sets $V_x$ together with $U$ form a locally finite cover. Indeed,
each spine is open and meets just one $V_x$. At $p$ take the open
neighbourhood consisting of $p$ and all layers with $n\ge N_x+2$
on each spine $x$. It misses every $V_x$.

Each layer is compact since a single member of the original cover
meeting it leaves only finitely many of its points uncovered. Thus
each $V_x$ is covered by finitely many original members. Replace it
by its intersections with those members and retain $U$. This gives
a locally finite open refinement. $\blacksquare$
