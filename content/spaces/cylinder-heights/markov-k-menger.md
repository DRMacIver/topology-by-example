---
value: false
status: lean
lean: TopologyByExample.CylinderHeights.not_markovK
---
For $x\in M$ let $K_x$ be the whole slice at height $1/2$ of the
cylinder at $x$, a compact copy of $\beta\mathbb N$. Given a winning
Markov strategy, let $P_m$ consist of the $x\in M$ for which every
legal cover on turn $m$ receives a reply having a member containing
$K_x$. The sets $P_m$ cover $M$, for otherwise on each turn one could
choose a cover for which the reply fails to capture the same $K_x$.

Fix $y\in H\setminus M$. Take the family of proper open sets $U$
for which there is a neighbourhood $V$ of $y$ in $H$ with
$K_x\not\subseteq U$ for every $x\in M\cap V$. This is a $k$-cover.
Indeed each compact target has projection onto $B$ missing a point
$(y,v)$ by the [finite column property](results/projection.md).
Separate that point and the compact projection in $B$ by disjoint
open sets. The inverse image of the open set containing the projection
is a member of the family, since for every $x$ close to $y$ it misses
the whole column over $(x,v)$.

Play this cover on turn $m$. Intersecting the neighbourhoods for the
finitely many replies gives a neighbourhood of $y$ disjoint from $P_m$.
Thus $\overline{P_m}\subseteq M$. As $|M|=\mathfrak c$, this closure
is [finite](results/labels-large.md). Countably many finite sets cannot
cover $M$. $\blacksquare$
