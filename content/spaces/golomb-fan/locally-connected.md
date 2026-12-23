---
value: false
status: lean
lean: TopologyByExample.GolombFan.not_locallyConnectedSpace
---
Suppose that the fan is locally connected. Then so is its open subspace $G\times G$, where $G$ is the [Golomb space](../golomb-space/index.md). Fix $a\in G$. Let $U$ be an open subset of $G$ and $x\in U$. There is a connected open set $V\subseteq U\times G$ that contains $(x,a)$. The projection $G\times G\to G$ to the first factor is continuous and open, so it maps $V$ onto a connected open set that contains $x$ and is contained in $U$. Hence $G$ is locally connected. But the Golomb space is [not locally connected](../golomb-space/locally-connected.md), a contradiction. $\blacksquare$
