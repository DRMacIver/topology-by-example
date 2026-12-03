---
value: true
status: lean
lean: TopologyByExample.Tangora.totallyPathDisconnectedSpace
---
## Proof

Let $\gamma : I \to \mathbb{R}$ be a continuous path into Tangora's space. Its image $\gamma(I)$ is compact in Tangora's topology and hence [countable](results/compact-subsets.md). Because Tangora's topology refines the Euclidean topology, $\gamma$ is also continuous into the Euclidean real line, so $\gamma(I)$ is connected in the Euclidean topology. Any Euclidean connected subset of $\mathbb{R}$ containing two distinct points $x < y$ contains the uncountable interval $[x, y]$, so $\gamma(I)$ has at most one point. Hence every path is constant. $\blacksquare$
