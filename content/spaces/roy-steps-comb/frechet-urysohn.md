---
value: false
status: lean
lean: TopologyByExample.RoyComb.not_frechetUrysohnSpace
---
The space $X$ is a [connected Urysohn space](../dyadic-steps-roy-lattice-upper/index.md) with more than one point, so $b$ is not isolated in $X$. Let
$$A=\{(x,y)\in Y:x\ne b,\ y\ne b\}.$$
Let $U$ be an open neighbourhood of $(b,b)$. Since $b$ is not isolated, there is a point $x\ne b$ with $(x,b)\in U$, and then there is a point $y\ne b$ with $(x,y)\in U$. So $(b,b)\in\overline A$.

Suppose that a sequence of points $(x_n,y_n)\in A$ converges to $(b,b)$. The first projection is [continuous](urysohn.md), so $x_n\to b$. Since $x_n\ne b$ for all $n$, each point of $X$ occurs only finitely often in the sequence $(x_n)$. So the set $\{(x_n,y_n):n\in\mathbb N\}$ meets each tooth in a finite set, and it does not meet the base. Hence it is closed, and it does not contain $(b,b)$, a contradiction. $\blacksquare$
