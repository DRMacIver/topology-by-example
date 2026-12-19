---
name: A local closure criterion for Gδ sets in spaces with a σ-locally finite network
kind: general
concerns:
  properties: [sigma-locally-finite-network, gdelta-space]
status: lean
lean: TopologyByExample.NetworkSeparation.gdelta
---
## Statement

Let $X$ have a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
and let $S\subseteq U$ with $U$ open. Suppose every point of $U\setminus S$
has a neighbourhood whose closure misses $S$. Then $S$ is a $G_\delta$ in $X$.

## Proof

Write the network as $\bigcup_n\mathcal N_n$ with each $\mathcal N_n$
locally finite. Let $C_n$ be the union of the closures of those
$A\in\mathcal N_n$ for which $\overline A$ misses $S$. Each $C_n$ is
closed, since taking closures preserves local finiteness.

Every point of $U\setminus S$ lies in some such $A$, by applying the
network property inside the neighbourhood given in the hypothesis.
Thus $S=U\cap\bigcap_n(X\setminus C_n)$. $\blacksquare$
