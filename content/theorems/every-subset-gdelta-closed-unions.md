---
name: "Countable closed unions of Q-spaces"
kind: general
concerns: {properties: [every-subset-gdelta]}
status: lean
lean: TopologyByExample.EverySubsetGDelta.of_closed_iUnion
---
## Statement

A countable union of closed [Q-spaces](../properties/every-subset-gdelta.md)
is a Q-space.

## Proof

Let $X=\bigcup_i S_i$ be the closed cover. For $A\subseteq X$,
write each $A\cap S_i$ as a [countable union of closed sets](../properties/every-subset-gdelta.md)
in $S_i$. These sets are closed in $X$ as well. There are only
countably many of them and their union is $A$. $\blacksquare$
