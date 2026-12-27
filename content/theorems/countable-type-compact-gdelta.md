---
name: Compact Gδ supersets in spaces of countable type
kind: general
concerns: {properties: [countable-type, compact]}
status: lean
lean: TopologyByExample.CountableTypeSpace.exists_compact_gdelta
---
## Statement

In a space [of countable type](../properties/countable-type.md), each compact set is contained in a compact $G_\delta$ set.

## Proof

Given a compact set $K$, choose a compact $L\supseteq K$ with a countable
outer base of open sets $U_n$. Their intersection $G$ is a $G_\delta$
containing $K$. Given a cover of $G$ by open sets of the space, finitely
many cover $L$. Their union contains some $U_n$, hence contains $G$.
Thus $G$ is compact. $\blacksquare$
