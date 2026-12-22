---
name: Jones chains of locally compact totally disconnected spaces are totally disconnected
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.totallyDisconnectedSpace
---
## Statement

Let $Y$ be a [Hausdorff](../properties/t2.md), locally compact and [totally disconnected](../properties/totally-disconnected.md) space and let $H,K\subseteq Y$ be disjoint closed sets. Then the [Jones chain](../glossary/jones-chain.md) $J(Y,H,K)$ is totally disconnected.

## Proof

Let $C\subseteq J(Y,H,K)$ be a connected set with at least two points. Suppose that $C$ contains a point $p$ of a level, and let $x\in C$ be another point. By the theorem on [open and closed sets in Jones chains](jones-chain-clopen-separation.md) there is an open and closed set that contains $p$ and not $x$. This contradicts the connectedness of $C$. So $C=\{-\infty,+\infty\}$. This set is discrete, so it is not connected, a contradiction. $\blacksquare$
