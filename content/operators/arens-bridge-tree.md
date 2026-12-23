---
name: Arens bridge tree
arity: 1
lean: TopologyByExample.ArensTree.Tree {arg1}
notation: 'T({arg1})'
phrase: the Arens bridge tree over {arg1}
---
## Definition

Fix a free ultrafilter $\mathcal V$ on $\mathbb N$. A statement holds *for almost all $n$* if the set of all $n$ for which it holds belongs to $\mathcal V$. The *bridge* $Z$ is the countable set of the following points, for $n,k,j\in\mathbb N$.

- The *left corner* $l$ and the *right corner* $r$.
- The points $m_n$.
- The points $s^c_{nk}$ for $c\in\{0,1,2\}$.
- The points $d^t_{nkj}$ for $t\in\{0,1,2,3,4\}$.

A subset $U$ of $Z$ is open if it satisfies the following conditions.

- If $l\in U$, then for almost all $n$, for almost all $k$, for almost all $j$ we have $d^0_{nkj}\in U$. If $r\in U$, the same is true of $d^3_{nkj}$.
- If $m_n\in U$, then for almost all $k$, for almost all $j$ the points $d^1_{nkj}$, $d^2_{nkj}$ and $d^4_{nkj}$ belong to $U$.
- If $s^0_{nk}\in U$, then $d^0_{nkj},d^1_{nkj}\in U$ for almost all $j$. If $s^1_{nk}\in U$, then $d^2_{nkj},d^3_{nkj}\in U$ for almost all $j$. If $s^2_{nk}\in U$, then $d^4_{nkj}\in U$ for almost all $j$.

So the points $d^t_{nkj}$ are isolated.

The **Arens bridge tree** over a space $X$ is the following space $T$. Let $I=\mathbb N$ and $\mathcal U=\mathcal V$. The vertices of $T$ are the points of $X$, an *apex* $a_i$ for each $i\in I$, and the vertices that arise in the following way. To every vertex $w$ and every $i\in I$ we attach a copy of $Z$, given by an injective map $\rho_{w,i}:Z\to T$ with $\rho_{w,i}(r)=a_i$. The points $\rho_{w,i}(z)$ with $z\ne r$ are new vertices, and copies are attached to them in turn. Vertices with different descriptions are different.

A subset $U$ of $T$ is open if $U\cap X$ is open in $X$, every set $\rho_{w,i}^{-1}(U)$ is open in $Z$, and for every $w\in U$ the set of all $i$ with $\rho_{w,i}(l)\in U$ belongs to $\mathcal U$.
