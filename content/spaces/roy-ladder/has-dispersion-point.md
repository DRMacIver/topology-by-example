---
value: true
status: lean
lean: TopologyByExample.RoyLadder.hasDispersionPoint
---
The point $b$ is a [dispersion point of $X$](../roy-lattice-upper/has-dispersion-point.md). So $X$ is connected, and $X\setminus\{b\}$ is totally disconnected.

*The space $Y$ is connected.* The topology of $Y$ is coarser than the auxiliary topology, so it suffices to show that $Y$ is connected in the auxiliary topology. Let $C$ be open and closed in this topology, and for an index $s$ let $C_s=\{x\in X:(s,x)\in C\}$. Let $x\in C_s$. Since $C$ is open, there are a neighbourhood $V$ of $x$ in $X$ and a set $N\in\mathcal U$ such that $(s^\frown(*,n),y)\in C$ for all $n\in N$ and $y\in V$. Let $y\in V$. If $y\notin C_s$, then, since the complement of $C$ is open, there is a set $N'\in\mathcal U$ with $(s^\frown(*,n),y)\notin C$ for all $n\in N'$. This is impossible, because $N\cap N'\neq\varnothing$. So $V\subseteq C_s$, and $C_s$ is open. The same argument for the complement of $C$ shows that $C_s$ is closed. Since $X$ is connected, $C_s$ is empty or equal to $X$. If $p\in C$, then $b\in C_s$ for every $s$, and so $C=Y$. If $p\notin C$, then $C=\varnothing$ in the same way.

*The space $Y\setminus\{p\}$ is totally disconnected.* Let $C\subseteq Y\setminus\{p\}$ be connected. For each index $e$ the [map $r_e\colon Y\to X$](urysohn.md) is continuous. It maps $(s,x)$ to $x$ if $s$ extends $e$ and to $b$ otherwise. The set $r_\varnothing(C)$ is a connected subset of $X\setminus\{b\}$, so it has at most one point. Hence there is a point $x\in X$ such that $C$ consists of points $(s,x)$. For each $e$ the set $r_e(C)$ is a connected subset of $\{b,x\}$. A finite connected subset of a T₁ space has at most one point. So $r_e$ is constant on $C$ for every $e$. The maps $r_e$ [separate the points of $Y$](urysohn.md), and so $C$ has at most one point. $\blacksquare$
