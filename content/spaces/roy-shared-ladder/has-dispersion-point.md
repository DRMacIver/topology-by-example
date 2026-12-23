---
value: true
status: lean
lean: TopologyByExample.RoySharedLadder.hasDispersionPoint
---
*The space $Y$ is connected.* Let $C$ be open and closed in $Y$, and for an index $s$ let $C_s=\{x\in X:(s,x)\in C\}$. Let $x\in C_s$. Since $C$ is open, there are a neighbourhood $V$ of $x$ in $X$ and a set $N\in\mathcal U$ such that $(s^\frown(*,n),y)\in C$ for all $n\in N$ and $y\in V$. Let $y\in V$. If $y\notin C_s$, then there is a set $N'\in\mathcal U$ with $(s^\frown(*,n),y)\notin C$ for all $n\in N'$, since the complement of $C$ is open. This is impossible, because $N\cap N'\ne\varnothing$. So $V\subseteq C_s$, and $C_s$ is open. The same argument for the complement of $C$ shows that $C_s$ is closed. The space $X$ is [connected](../roy-lattice-upper/has-dispersion-point.md), so $C_s$ is empty or equal to $X$. If $p\in C$, then $b\in C_s$ for every $s$, and so $C=Y$. If $p\notin C$, then $C=\varnothing$ in the same way.

*The space $Y\setminus\{p\}$ is totally disconnected.* The topology of $Y$ is [finer than the topology of the tree of copies of Roy's lattice](index.md). So a connected subset of $Y\setminus\{p\}$ is also connected in that tree. There $Y\setminus\{p\}$ is [totally disconnected](../roy-ladder/has-dispersion-point.md), and so the set has at most one point. $\blacksquare$
