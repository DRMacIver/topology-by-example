---
name: Path connected chains
kind: general
concerns:
  properties: [path-connected, locally-path-connected]
status: lean
lean: TopologyByExample.JonesChain.paths
---
## Statement

Let $C_A(Z)$ be a [chain](../glossary/chain-along-thick-family.md) with the chain filter $\{Z\}$, and let $Z$ be [path connected](../properties/path-connected.md).

1. The space $C_A(Z)$ is path connected.
2. If $Z$ is [locally path connected](../properties/locally-path-connected.md), then so is $C_A(Z)$.

## Proof

*Paths to an apex.* Let $x\in Z_n$. We show that there is a path from $x$ to $+\infty$ that runs in $\{+\infty\}\cup\bigcup_{m\ge n}Z_m$. For $k\ge0$ choose a common point $u_k$ of $Z_{n+k}$ and $Z_{n+k+1}$. Run from $x$ to $u_0$ inside $Z_n$ on $[0,\frac12]$, and from $u_k$ to $u_{k+1}$ inside $Z_{n+k+1}$ on $[1-2^{-k-1},1-2^{-k-2}]$. Let the value at $1$ be $+\infty$. A neighbourhood of $+\infty$ contains all copies $Z_m$ with $m$ sufficiently large. So this path is continuous at $1$. In the same way there is a path from $x$ to $-\infty$ in $\{-\infty\}\cup\bigcup_{m\le n}Z_m$.

*1.* The copies are path connected, and consecutive copies have a common point. So the union of the copies is path connected, and the apices are joined to it by paths.

*2.* Let $W$ be a neighbourhood of $x$. If $x=+\infty$, then $W$ contains the set $\{+\infty\}\cup\bigcup_{m>c}Z_m$ for some $c$. This is a [neighbourhood](chain-neighbourhoods.md) of $+\infty$, and all its points are joined to $+\infty$ by a path in this set. The argument for $-\infty$ is the same. If $x$ is a point of a copy, consider for every pair $(m,w)$ with $\kappa_m(w)=x$ the path component $Q_{m,w}$ of $w$ in $\kappa_m^{-1}(W)$. The union of the sets $\kappa_m(Q_{m,w})$ is a path connected neighbourhood of $x$ in $W$. $\blacksquare$
