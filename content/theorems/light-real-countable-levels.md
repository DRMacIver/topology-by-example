---
name: 'A dense set of countable levels meets every nondegenerate connected set'
kind: general
status: lean
lean: TopologyByExample.Crossing.countable_meeting_of_light
concerns:
  properties: [totally-disconnected, connected]
---
## Statement

Let $g:X\to\mathbb R$ be continuous with
[totally disconnected](../properties/totally-disconnected.md) fibres.
If $S\subseteq\mathbb R$ is countable and dense and $g^{-1}\{s\}$ is
countable for each $s\in S$, then $g^{-1}[S]$ is countable and meets every
[connected](../properties/connected.md) subset of $X$ containing at least
two points.

## Proof

The inverse image is a countable union of countable level sets.
A connected set with two distinct points cannot lie in one level set.
Its image is an interval of positive length and therefore meets $S$. $\blacksquare$
