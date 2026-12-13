---
value: false
status: lean
lean: TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.not_ccc
---
## Proof

Pick an open ball $B_0$ in the level $L$ around the base point $b_0$ in the upper half-plane, small enough to stay strictly above the real axis (hence disjoint from the gluing sets $H$ and $K$). For each $r \in \mathbb{R}$, inductively define $U_r = \bigcup_{k \in \mathbb{N}} S_{r, k}$ where $S_{r, 0}$ consists of points at index $r$, layer $0$, with level coordinate in $B_0$, and $S_{r, k+1}$ adds the positive tail (layers $\ge 2$) of every corkscrew copy whose positive pole lies in $S_{r, k}$ and the negative tail (layers $\le -2$) of every corkscrew copy whose negative pole lies in $S_{r, k}$. Each $U_r$ is nonempty (containing $(r, 0, b_0)$) and open in the final topology because its preimage under every corkscrew copy is a union of the open ball at layer $0$ (when the index is $r$) and open positive/negative tails. By induction on $k_1 + k_2$, the stages $S_{r, k_1}$ and $S_{s, k_2}$ are disjoint whenever $r \ne s$, so $\{U_r : r \in \mathbb{R}\}$ is an uncountable family of pairwise disjoint nonempty open sets. $\blacksquare$
