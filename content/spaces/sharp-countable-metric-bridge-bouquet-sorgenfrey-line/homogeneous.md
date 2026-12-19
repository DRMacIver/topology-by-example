---
value: false
status: lean
lean: TopologyByExample.LiphamSharp.CountableSorgenfrey.not_homogeneousSpace
---
## Proof

A point $(b,y)$ with $y\in Y\setminus P$ has the open neighbourhood $c_b(Y\setminus P)$, which is homeomorphic to a subspace of the [metrizable](../countable-metric-bridge-tree/metrizable.md) space $Y$.

On the other hand, let $b_0$ be any point of the Sorgenfrey line, and suppose that $V$ is a metrizable open neighbourhood of $b_0$. It contains a clopen interval $[b_0,c)$. This interval is Lindelöf, because the line is [Lindelöf](../sorgenfrey-line/lindelof.md), and metrizable, so it would be second countable. It is not: a base must contain, for each $x\in[b_0,c)$, a set with least element $x$. So no open neighbourhood of $b_0$ is metrizable. Since $B$ is a subspace of $X$ and [subspaces of metrizable spaces are metrizable](../../theorems/subspace-metrizable.md), no open neighbourhood of $b_0$ in $X$ is metrizable either. So no homeomorphism of $X$ takes $(b,y)$ to $b_0$. $\blacksquare$
