---
name: Jones chains of countably compact spaces are countably compact
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.countablyCompactSpace
---
## Statement

Let $Y$ be a [countably compact](../properties/countably-compact.md) space and let $H,K\subseteq Y$ be disjoint closed sets. Then the [Jones chain](../glossary/jones-chain.md) $J(Y,H,K)$ is countably compact.

## Proof

Let $\mathcal U$ be a countable open cover of $J(Y,H,K)$. Choose a member that contains $+\infty$ and a member that contains $-\infty$. They contain all but finitely many levels. Each of the remaining levels is a continuous image of $Y$, so it is covered by finitely many members of $\mathcal U$. $\blacksquare$
