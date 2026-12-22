---
name: Jones chains of regular spaces are regular
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.regularSpace
---
## Statement

Let $Y$ be a [regular](../properties/regular.md) space and let $H,K\subseteq Y$ be disjoint closed sets. Then the [Jones chain](../glossary/jones-chain.md) $J(Y,H,K)$ is regular.

## Proof

We show that every point has a neighbourhood base of closed sets. At the ends this is part of the description of the neighbourhoods.

Let $p=[n,y]$ with $y\notin H\cup K$, and let $[n,V]$ be a basic neighbourhood of $p$. Since $Y$ is regular, $y$ has a closed neighbourhood $C\subseteq V$. The set $[n,C]$ is a neighbourhood of $p$, and it is closed because the level is a closed copy of $Y$.

Let $p=[n,y]=[n+1,y]$, and let $[n,V]\cup[n+1,V]$ be a basic neighbourhood of $p$. Let $C\subseteq V$ be a closed neighbourhood of $y$ in $Y$. The set $[n,C]\cup[n+1,C]$ is a closed neighbourhood of $p$ contained in the given one. $\blacksquare$
