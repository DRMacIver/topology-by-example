---
name: Connected and locally connected chains
kind: general
concerns:
  properties: [connected, locally-connected]
status: lean
lean: TopologyByExample.JonesChain.connectedness
---
## Statement

Let $C_A(Z)$ be a [chain](../glossary/chain-along-thick-family.md) with the chain filter $\mathcal F$.

1. If $Z$ is [connected](../properties/connected.md), then so is $C_A(Z)$.
2. If $Z$ is [locally connected](../properties/locally-connected.md) and every member of $\mathcal F$ contains a connected member of $\mathcal F$, then $C_A(Z)$ is locally connected.

## Proof

*1.* Consecutive copies have a common point. So the union of all copies is connected. Every neighbourhood of an apex contains points of copies. So the union of the copies is dense, and $C_A(Z)$ is connected.

*2.* Let $W$ be a neighbourhood of a point $x$. We find a connected [neighbourhood](chain-neighbourhoods.md) of $x$ in $W$. Let $x=+\infty$. There is $c$ such that $\kappa_n^{-1}(W)\in\mathcal F$ for all $n>c$. For these $n$ choose a connected set $P_n\in\mathcal F$ with $P_n\subseteq\kappa_n^{-1}(W)$. The sets $\kappa_n(P_n)$ and $\kappa_{n+1}(P_{n+1})$ have a common point. So the union $P$ of the sets $\kappa_n(P_n)$ with $n>c$ is connected. The set $P\cup\{+\infty\}$ is a neighbourhood of $+\infty$ in $W$. It is connected, because $+\infty$ lies in the closure of $P$: if $V$ is a neighbourhood of $+\infty$, then $\kappa_n^{-1}(V)\cap P_n\in\mathcal F$ for some $n>c$, and this set is nonempty. The argument for $-\infty$ is the same.

Let $x$ be a point of a copy. For every pair $(m,w)$ with $\kappa_m(w)=x$ let $Q_{m,w}$ be the component of $w$ in $\kappa_m^{-1}(W)$. It is a neighbourhood of $w$, as $Z$ is locally connected. The union of the sets $\kappa_m(Q_{m,w})$ is a neighbourhood of $x$ in $W$. It is connected, since all these sets are connected and contain $x$. $\blacksquare$
