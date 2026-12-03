---
name: A closed infinite discrete edge
status: lean
lean: TopologyByExample.TychonoffCorkscrew.closedEmbedding_rightEdge
order: 15
---
## Statement

The map $k \mapsto q_0(\omega_1, k)$ from the discrete space $\mathbb{N}$ into the Tychonoff corkscrew $X$ is a closed embedding, identifying $\mathbb{N}$ with the right edge $q_0(K)$ of the $0$-th plank quadrant.

## Proof

Consider first the map $v : \mathbb{N} \to P$ given by $v(k) = (\omega_1, k)$. Because $\mathbb{N}$ is discrete, $v$ is continuous; its composition with the second projection $P \to [0, \omega]$ is the open inclusion $\mathbb{N} \hookrightarrow [0, \omega]$, which is an embedding, so $v$ is a topological embedding. Its image is the right edge $K = \{\omega_1\} \times \mathbb{N}$, which is closed in $P$ as the preimage of the closed singleton $\{\omega_1\}$ under the first projection $P \to [0, \omega_1]$. Thus $v : \mathbb{N} \to P$ is a closed embedding.

Composing $v$ with the [closed embedding $q_0 : P \to X$](closed-plank.md) gives a closed embedding $k \mapsto q_0(\omega_1, k)$ of $\mathbb{N}$ onto $q_0(K)$ in $X$. $\blacksquare$
