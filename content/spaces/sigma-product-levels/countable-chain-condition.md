---
value: true
status: lean
lean: TopologyByExample.SigmaLevels.ccc
---
A bijection between $\mathbb R$ and $[0,1]$ gives a homeomorphism between $Q$ and the cube $[0,1]^{[0,1]}$, which [is separable](../continuum-cube/separable.md). So $Q$ [satisfies the countable chain condition](../../theorems/separable-implies-countable-chain-condition.md).

Suppose that $\mathcal W$ is an uncountable family of pairwise disjoint nonempty open subsets of $X$. For each $W\in\mathcal W$ there are a nonempty open set $V(W)\subseteq Q$ and an $n(W)\in\mathbb N$ such that $W$ contains all points of $X\cap V(W)$ of level at least $n(W)$. There is an $n$ such that $n(W)=n$ for uncountably many $W$. For two different sets $W,W'$ among these the open set $V(W)\cap V(W')$ is empty. Otherwise by [(D)](index.md) it would contain a point of level $n$, and this point would belong to $W\cap W'$. This gives uncountably many pairwise disjoint nonempty open subsets of $Q$, a contradiction. $\blacksquare$
