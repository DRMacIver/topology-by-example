---
value: false
status: lean
lean: TopologyByExample.HalfVaughanChain.not_separableSpace
---
Suppose that the space is separable. By the theorem on [separable Jones chains](../../theorems/jones-chain-countable-subset.md) and the remark after it, there is a countable set $D\subseteq V$ whose closure contains $V\setminus(H\cup K)$, the union of the columns. The ranks of the points of $D$ have a countable upper bound $\alpha$. The set of points of rank at most $\alpha$ is [closed](../vaughan-space/results/initial-parts-compact.md), so it contains $\overline D$. But the column over $\alpha+1$ is not contained in it, a contradiction. $\blacksquare$
