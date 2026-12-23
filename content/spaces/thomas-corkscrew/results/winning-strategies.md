---
name: Winning strategies at all points
status: lean
lean: TopologyByExample.ThomasCorkscrew.isWinningPoint
---
## Statement

At every point of the Thomas corkscrew the first player has a [winning strategy](../../../theorems/winning-strategy-frechet-urysohn.md): neighbourhoods of the point can be chosen one after the other, each depending on the points chosen before, so that every sequence of points chosen from them converges to the point.

## Proof

We show that every point $x$ satisfies one of the two [criteria for a winning strategy](../../../theorems/winning-strategy-criteria.md). The space is [T₁](../../../theorems/t2-implies-t1.md), as it is [regular](../regular.md) and [scattered](../scattered.md) and hence Hausdorff.

*The ends.* The points $a^+$ and $a^-$ have countable neighbourhood bases in $Z$, given by the unions of the planks $P_n$ with $n\ge N$ and with $n\le -N$, respectively, together with the end.

*Points of the Thomas plank.* Let $(r,k)\in P$ with $r\in\mathbb R$. The column $\{r\}\times[0,\omega]$ is open and first countable, so $(r,k)$ has a countable neighbourhood base. Now consider $(\infty,k)\in P$ with $k\in\mathbb N$. The row $N=(\mathbb R\cup\{\infty\})\times\{k\}$ is open, and $N\setminus U$ is finite for every neighbourhood $U$ of $(\infty,k)$.

*Points of the corkscrew.* The quotient map $q:Z\to X$ is [closed](../regular.md), and its fibres have at most two points. So a set $V$ is a neighbourhood of $x$ if and only if $q^{-1}(V)$ is a neighbourhood of every point of $q^{-1}(x)$. Hence the neighbourhoods of $x$ are the sets that contain $q(O)$ for a union $O$ of neighbourhoods of the points in the fibre. If $x$ is an end, then its fibre has one point, and $x$ has a countable neighbourhood base. Otherwise the points of $q^{-1}(x)$ are copies of one point $y$ of $P$. Each $P_n$ is an open subspace of $Z$ that is a copy of $P$, so the neighbourhoods of these points in $Z$ are given by those of $y$ in $P$. If $y$ has a countable neighbourhood base, then so does $x$. If $y=(\infty,k)$, let $N$ be the union of the images of the rows through the points of the fibre. For every neighbourhood $U$ of $x$ the set $N\setminus U$ is finite. $\blacksquare$
