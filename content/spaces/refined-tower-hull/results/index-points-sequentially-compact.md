---
name: Sequences of points of $A$
status: lean
lean: TopologyByExample.TowerHull.isSeqCompact_indexCodes
order: 30
---
## Statement

Every sequence in $A$ has a subsequence that converges to a point of $A$.

## Proof

Let $c(\alpha_0),c(\alpha_1),\dots$ be a sequence in $A$. The space $X$ is [sequentially compact](../../franklin-rajagopalan-space/sequentially-compact.md), and the indices form a closed subset of $X$, because the natural numbers are isolated. So a subsequence of $\alpha_0,\alpha_1,\dots$ converges in $X$ to an index $\alpha$. Since $c$ is continuous, the corresponding points converge to $c(\alpha)\in A$. $\blacksquare$
