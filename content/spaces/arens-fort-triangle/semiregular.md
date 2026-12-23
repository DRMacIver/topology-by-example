---
value: true
status: lean
lean: TopologyByExample.ArensFortTriangle.semiregularSpace
---
*A criterion.* Let $V$ be an open set such that every point $x\in X\setminus E$ with a neighbourhood $W$ satisfying
$W\cap E\subseteq V$ belongs to $V$. Then $\operatorname{int}\overline V=V$. For a point of $E\cap\overline V$ is
isolated and so belongs to $V$, and if $x\in X\setminus E$ is an interior point of $\overline V$, then
$W=\operatorname{int}\overline V$ is a neighbourhood of $x$ with $W\cap E\subseteq V$.

If $x\in E$, then $\{x\}$ is regular open, since the neighbourhoods of the other points are infinite.

*The points $q_i$.* Let $U$ be an open set containing $q_i$. Let $V$ consist of $q_i$, the points of $U\cap E_{i-1}$ and
the points $(i,n,m)\in U$ with $m\ne0$. This is an open set. Every neighbourhood of $q_{i-1}$ meets $E_{i-2}=E_{i+1}$,
as does every neighbourhood of $p$, and $V$ does not. Every neighbourhood of $q_{i+1}$ contains whole columns of
$E_i$, and $V$ contains none. So $V$ is regular open.

*The point $p$.* Let $U$ be an open set containing $p$. Let $V$ consist of $p$ and the points $(i,n,m)\in U$ with
$n\ne0$. This is an open set. Every neighbourhood of $q_i$ contains points of column $0$ of $E_i$, and $V$ does not.
So $V$ is regular open. $\blacksquare$
