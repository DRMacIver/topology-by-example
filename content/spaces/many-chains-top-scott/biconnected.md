---
value: false
status: lean
lean: TopologyByExample.MediumCluster10.manyChainsTop_not_biconnectedSpace
---
## Proof

Partition the space into the $0$-th chain $A = \{(0, k) : k \in \mathbb{N}\}$ and its complement $B = X \setminus A$. Any two open sets meeting $A$ at $(0, k_1)$ and $(0, k_2)$ both contain $(0, \max(k_1, k_2)) \in A$, so $A$ is connected and non-trivial. Any two open sets meeting $B$ both contain $\top \in B$, so $B$ is also connected and non-trivial. Hence the space is not biconnected. $\blacksquare$
