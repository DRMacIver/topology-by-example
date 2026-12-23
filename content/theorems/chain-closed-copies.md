---
name: The copies in a chain are closed
kind: general
status: lean
lean: TopologyByExample.JonesChain.isClosedEmbedding_copy
---
## Statement

Let $C_A(Z)$ be a [chain](../glossary/chain-along-thick-family.md). For every $n\in\mathbb Z$ the map $\kappa_n\colon Z\to C_A(Z)$ is a homeomorphism onto a closed subspace.

## Proof

The map $\kappa_n$ is continuous and injective. Let $S\subseteq Z$ be closed. We show that $\kappa_n(S)$ is closed. The set $\kappa_m^{-1}(\kappa_n(S))$ is $S$ for $m=n$. For $|m-n|=1$ it is a set of points of the thick family, and so it is closed. For $|m-n|\ge2$ it is empty. So the complement $U$ of $\kappa_n(S)$ has open preimages $\kappa_m^{-1}(U)$, and $\kappa_m^{-1}(U)=Z$ if $|m-n|\ge2$. As $Z$ belongs to the chain filter, $U$ is open. $\blacksquare$
