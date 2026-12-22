---
value: false
status: lean
lean: TopologyByExample.LongConeChain.not_separableSpace
---
Suppose that the chain is separable. By the theorem on [separable Jones chains](../../theorems/jones-chain-countable-subset.md) there is a countable set $D\subseteq L\times M$ whose closure contains $(L\times M)\setminus(H\cup K)$. For each $x\in L$ the point $(x,(x,\frac12))$ lies outside $H\cup K$, so $x$ lies in the closure of the first projection of $D$. So this projection is a countable dense subset of $L$. But [countable subsets of $L$ are bounded above](../long-ray/results/countable-sets-bounded.md), and $L$ is not. $\blacksquare$
