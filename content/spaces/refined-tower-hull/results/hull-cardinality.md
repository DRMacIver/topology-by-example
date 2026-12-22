---
name: Cardinality of the hull
status: lean
lean: TopologyByExample.TowerHull.mk_towerHull
order: 60
---
## Statement

The set $K$ has cardinality $\mathfrak c$.

## Proof

The points $s\,c(0)+(1-s)\,c(1)$ with $s\in[0,1]$ belong to $K$, and they are distinct, because their coordinates at the natural number $0$ are $s$. So $|K|\ge\mathfrak c$.

Let $f\in K$ and let $a_n=f_n$ for $n\in\mathbb N$. By [inequality 2](inequalities.md) the sum $a(S)=\sum_{n\in S}a_n$ is finite for every $S\subseteq\mathbb N$. The function $h(\alpha)=f_\alpha-a(C_\alpha)$ is increasing. Indeed, let $\alpha\le\beta$, and let $F=C_\alpha\setminus C_\beta$. For every finite $G\subseteq C_\beta\setminus C_\alpha$ we have $f_\beta-f_\alpha\ge a(G)-a(F)$ by inequality 3. Taking the supremum over $G$ gives $f_\beta-f_\alpha\ge a(C_\beta\setminus C_\alpha)-a(C_\alpha\setminus C_\beta)=a(C_\beta)-a(C_\alpha)$.

The point $f$ is determined by the sequence $(a_n)$ and the function $h$. There are $\mathfrak c$ sequences of real numbers. An increasing function $h$ on $\tau$ is determined by the map that sends each rational number $q$ to the least index $\alpha$ with $h(\alpha)>q$, or to a further symbol if there is no such index: we have $h(\beta)>q$ if and only if this least index exists and is at most $\beta$. Since [the tower number is at most $\mathfrak c$](../../../theorems/tower-number-at-most-continuum.md), there are at most $\mathfrak c^{\aleph_0}=\mathfrak c$ such maps. So $|K|\le\mathfrak c$. $\blacksquare$
