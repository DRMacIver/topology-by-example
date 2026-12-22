---
value: false
status: lean
lean: TopologyByExample.RoySharedLadder.not_semiregularSpace
---
Let $\varnothing$ be the empty index, and fix a point $x\ne b$ of $X$. Let $U$ be the set $Y$ without the points $(\varnothing,y)$ with $y\ne x$ and $y\ne b$. The empty index is not of the form $s^\frown(*,n)$. So $U$ satisfies the condition for open sets with $V=X$ at each of its points, and it is an open neighbourhood of $(\varnothing,x)$.

Suppose that there is a regular open set $G$ with $(\varnothing,x)\in G\subseteq U$. Since $G$ is open, there are an open neighbourhood $W$ of $x$ in $X$ with $b\notin W$ and a set $N\in\mathcal U$ such that $((*,n),y)\in G$ for all $n\in N$ and $y\in W$, where $(*,n)$ stands for the index with this single letter. Let $O=G\cup\{(\varnothing,y):y\in W\}$. The set $O$ is open, since the condition holds at the new points with $V=W$ and the set $N$.

We have $O\subseteq\overline G$. Indeed, let $y\in W$, and let $A$ be an open neighbourhood of $(\varnothing,y)$. Then $((*,n),y)\in A$ for all $n$ in some member of $\mathcal U$. This member meets $N$, so $A$ meets $G$.

Hence $O\subseteq\operatorname{int}\overline G=G\subseteq U$. So $W$ contains no point $y\ne x$. This is impossible, since $X$ is a [connected](../roy-lattice-upper/has-dispersion-point.md) [Urysohn](../roy-lattice-upper/urysohn.md) space with more than one point and has no isolated points. $\blacksquare$
