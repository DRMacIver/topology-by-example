---
value: false
status: lean
lean: TopologyByExample.ConvexVaughanChain.not_separableSpace
---
Suppose that the chain is separable. By the theorem on [separable Jones chains](../../theorems/jones-chain-countable-subset.md) there is a countable set $D\subseteq E$ whose closure contains $E\setminus(H\cup K)$. This set contains all points outside the copy of $V$, and [these points are dense](../convex-vaughan-extension/results/complement-of-copy-dense.md). So $D$ is dense in $E$. Since $E$ is [ω-bounded](../convex-vaughan-extension/omega-bounded.md), it is compact. But $E$ is Hausdorff and [not normal](../convex-vaughan-extension/normal.md), a contradiction. $\blacksquare$
