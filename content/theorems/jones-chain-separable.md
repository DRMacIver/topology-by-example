---
name: Jones chains of separable spaces are separable
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.separableSpace
---
## Statement

Let $Y$ be a nonempty [separable](../properties/separable.md) space and let $H,K\subseteq Y$ be disjoint closed sets. Then the [Jones chain](../glossary/jones-chain.md) $J(Y,H,K)$ is separable.

## Proof

Let $D\subseteq Y$ be countable and dense. The set of all $[n,d]$ with $n\in\mathbb Z$ and $d\in D$ is countable, and it is dense in each level. Every neighbourhood of an end contains a level, which is not empty. So the set is dense in $J(Y,H,K)$. $\blacksquare$

In the same way the points $[n,d]$ with $n\ge0$ and $d\in D$ form a dense subset of the upper half.
