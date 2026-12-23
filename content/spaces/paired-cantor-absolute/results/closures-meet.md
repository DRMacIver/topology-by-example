---
name: Closures of nonempty open sets of pairs of points of the absolute meet
status: lean
lean: TopologyByExample.Paired.inter_nonempty_of_mem_nhds
order: 3
---
## Statement

In the [space of pairs of points of the absolute of the Cantor set](../index.md), any closed neighbourhoods of any two points have a common point. Equivalently, the closures of any two nonempty open sets have a common point.

## Proof

*Claim: if $U\subseteq Z$ is open and $z\in U$, then $\{z,\sigma(z)\}$ lies in the closure of $U^*$.* Let $V\subseteq Z$ be open with $\{z,\sigma(z)\}\subseteq V$. The set $U\cap V$ is a nonempty open set. By the choice of $\sigma$ it contains a point $y$ with $\sigma(y)\in U\cap V$. Then $\{y,\sigma(y)\}\in U^*\cap V^*$. Since the sets $V^*$ with $\{z,\sigma(z)\}\subseteq V$ form a neighbourhood base of $\{z,\sigma(z)\}$, this proves the claim.

*The closures meet.* Every nonempty open set contains some nonempty $U^*$ with $U$ open in $Z$. For two such sets $U^*$ and $V^*$ there is a $z\in U$ with $\sigma(z)\in V$. By the claim, applied to $z\in U$ and to $\sigma(z)\in V$, the point $\{z,\sigma(z)\}$ lies in the closures of both. This gives the statement on closed neighbourhoods, since a closed neighbourhood contains the closure of its nonempty interior. $\blacksquare$
