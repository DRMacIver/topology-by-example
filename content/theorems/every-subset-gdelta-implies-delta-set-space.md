---
name: "Q-spaces are $\\Delta$-spaces"
kind: implication
hypotheses: [every-subset-gdelta]
conclusion: delta-set-space
status: lean
lean: TopologyByExample.EverySubsetGDelta.deltaSet
---
## Statement

Every [Q-space](../properties/every-subset-gdelta.md) is a [$\Delta$-space](../properties/delta-set-space.md).

## Proof

Given an increasing countable cover $(H_n)$, write each $H_i$
as a union of countably many closed sets $F_{ij}$.
The finite union of the $F_{ij}$ with $i,j\le n$ is closed and
lies in $H_n$. Since these unions cover the space, the
[closed cover criterion](delta-set-space-closed-cover-criterion.md) applies. $\blacksquare$
