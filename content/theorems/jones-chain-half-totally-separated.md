---
name: The upper half of a Jones chain of a locally compact totally disconnected space is totally separated
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.totallySeparatedSpace_half
---
## Statement

Let $Y$ be a [Hausdorff](../properties/t2.md), locally compact and [totally disconnected](../properties/totally-disconnected.md) space and let $H,K\subseteq Y$ be disjoint closed sets. Then the upper half of the [Jones chain](../glossary/jones-chain.md) $J(Y,H,K)$ is [totally separated](../properties/totally-separated.md).

## Proof

Of two different points of the upper half at least one lies in a level. By the theorem on [open and closed sets in Jones chains](jones-chain-clopen-separation.md) there is an open and closed set of $J(Y,H,K)$ that contains exactly one of them. Its intersection with the upper half is open and closed there. $\blacksquare$
