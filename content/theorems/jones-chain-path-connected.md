---
name: Jones chains of path connected spaces are path connected
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.pathConnectedSpace
---
## Statement

Let $Y$ be a [path connected](../properties/path-connected.md) space and let $H,K\subseteq Y$ be disjoint nonempty closed sets. Then the [Jones chain](../glossary/jones-chain.md) $J(Y,H,K)$ is path connected.

## Proof

Each level is path connected, and the levels $n$ and $n+1$ meet, since $H$ and $K$ are not empty. So any two points in levels are joined by a path.

We show that a point of level $0$ is joined to $+\infty$ by a path. Choose $h\in H$ and $k\in K$. For $n\ge1$ let $p_n$ be the point $[n,h]$ if the levels $n-1$ and $n$ are glued along $H$, and $[n,k]$ if they are glued along $K$. Both $p_n$ and $p_{n+1}$ lie in level $n$, so there is a path $\gamma_n$ from $p_n$ to $p_{n+1}$ in this level. Let $\gamma\colon[0,1]\to J(Y,H,K)$ follow $\gamma_n$ on the interval $[1-\frac1n,1-\frac1{n+1}]$ for each $n\ge1$, and let $\gamma(1)=+\infty$. It is continuous at every $t<1$. For each $N\ge1$ it maps $[1-\frac1N,1]$ into the union of $\{+\infty\}$ and the levels $n\ge N$, so it is also continuous at $1$. It starts at the point $p_1$, which lies in level $0$.

Reversing the order of the levels gives a path to $-\infty$. $\blacksquare$
