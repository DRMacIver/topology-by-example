---
value: false
status: lean
lean: TopologyByExample.LongRayChain.not_separableSpace
---
Suppose that the chain is separable. By the theorem on [separable Jones chains](../../theorems/jones-chain-countable-subset.md) there is a countable set $D\subseteq L$ whose closure contains $L\setminus\{0,1\}$. By the result that [countable sets are bounded above](../long-ray/results/countable-sets-bounded.md), $D$ has an upper bound $b$. The closure of $D$ is contained in the closed set $\{x:x\le b\}$, but $L$ has points above both $b$ and $1$, a contradiction. $\blacksquare$
