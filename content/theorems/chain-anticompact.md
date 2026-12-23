---
name: Chains with finite compact sets
kind: general
concerns:
  properties: [anticompact]
status: lean
lean: TopologyByExample.JonesChain.anticompactSpace
---
## Statement

Let $Z$ be an [anticompact](../properties/anticompact.md) $T_1$ space, and let $C_A(Z)$ be a [chain](../glossary/chain-along-thick-family.md) whose chain filter contains the complement of every point of $Z$. Then $C_A(Z)$ is anticompact.

## Proof

Let $K\subseteq C_A(Z)$ be compact, and let $K'$ be the set of all points of $K$ that are not apices. Let $S\subseteq K'$. We show that $S$ is closed. For every $n$ the set $\kappa_n^{-1}(K)$ is compact, because $\kappa_n$ is a [closed embedding](chain-closed-copies.md). So it is finite. Hence $\kappa_n^{-1}(S)$ is finite. It is closed in $Z$, and its complement belongs to the chain filter. So the complement of $S$ is open.

In particular $K'$ is a closed subset of the compact set $K$, and all its subsets are closed. So $K'$ is compact and discrete, and hence finite. As there are at most two apices, $K$ is finite. $\blacksquare$
