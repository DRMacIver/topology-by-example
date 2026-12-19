---
value: false
status: lean
lean: TopologyByExample.LiphamSharp.CountableArens.not_homogeneousSpace
---
## Proof

A point $(b,y)$ with $y\in Y\setminus P$ has the open neighbourhood $c_b(Y\setminus P)$, which is homeomorphic to a subspace of the [metrizable](../countable-metric-bridge-tree/metrizable.md) space $Y$.

On the other hand, let $b_0=m$ be a point of the middle line $M$ of the [Arens square](../arens-square/index.md). No open neighbourhood $V$ of $m$ in $B$ is regular. Indeed, $V$ contains a strip $U_\varepsilon(m)$. Take a point $s$ of $S$ in that strip and $r>0$ smaller than $|s_x-\tfrac12|$ such that $U_r(s)\subseteq U_\varepsilon(m)$. For every $\delta\le r$, a point of $M$ in the strip whose height is within $\delta$ of $s_y$ lies in the closure of $U_\delta(s)$, since each of its strips meets that square; it does not lie in $U_r(s)$. So no closed neighbourhood of $s$ in $V$ lies in $U_r(s)$. Hence $V$ is not metrizable. Since $B$ is a subspace of $X$ and [subspaces of metrizable spaces are metrizable](../../theorems/subspace-metrizable.md), no open neighbourhood of $b_0$ in $X$ is metrizable either. So no homeomorphism of $X$ takes $(b,y)$ to $b_0$. $\blacksquare$
