---
value: false
status: lean
lean: TopologyByExample.BellLadder.not_compactSpace
---
Suppose that $X$ is compact. The space $K$ is Hausdorff, so $X$ is closed in $K$. By Fact 4 it is dense in $K$, so
$X = K$.

The point $g_\emptyset$ lies in $K$. Its coordinate at $(\alpha, \emptyset)$ is $1$ for every $\alpha$, since
$f_{g_\emptyset}$ is constantly $1$ and so has pattern $\emptyset$ at every level. Hence every level is active for
$g_\emptyset$, and it is bounded at no $\alpha$. So $g_\emptyset \in K \setminus X$, a contradiction. $\blacksquare$
