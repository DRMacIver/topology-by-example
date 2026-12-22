---
name: Jones chains of locally path connected, path connected spaces
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.locallyPathConnectedSpace
---
## Statement

Let $Y$ be a space that is [path connected](../properties/path-connected.md) and [locally path connected](../properties/locally-path-connected.md), and let $H,K\subseteq Y$ be disjoint nonempty closed sets. Then the [Jones chain](../glossary/jones-chain.md) $J(Y,H,K)$ is locally path connected.

## Proof

We show that every point has a neighbourhood base of path connected sets.

Every neighbourhood of a point $[n,y]$ with $y\notin H\cup K$ contains a neighbourhood $[n,V]$ with $V$ open and path connected. Every neighbourhood of a point $[n,y]=[n+1,y]$ contains a neighbourhood $[n,V]\cup[n+1,V]$ with $V\ni y$ open and path connected. This set is the union of two path connected sets with a common point.

For $N\in\mathbb Z$ let $T_N$ consist of $+\infty$ and the levels $n\ge N$. These sets form a neighbourhood base at $+\infty$. Consecutive levels meet, so the union of the levels $n\ge N$ is path connected. As in the proof that [the chain is path connected](jones-chain-path-connected.md), a path that passes through the levels $N,N+1,\dots$ in turn joins a point of level $N$ to $+\infty$ in $T_N$. So $T_N$ is path connected. Reversing the order of the levels gives the same for $-\infty$. $\blacksquare$
