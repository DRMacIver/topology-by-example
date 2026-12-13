---
value: false
status: lean
lean: TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.not_ccc
---
## Proof

Let $p_2 = (0, 2)$ in the Niemytzki plane and let $B_0$ be the open Euclidean ball of radius $1/2$ around $p_2$, which stays strictly above the real axis and is disjoint from the gluing sets. For each $r \in \mathbb{R}$, inductively build $V_r = \bigcup_{k \in \mathbb{N}} S_{r, k} \subseteq B$, starting with points in corkscrew copy $\mathrm{inr}(r)$ at layer $0$ with coordinate in $B_0$, and at each step adding the positive tail (layers $\ge 2$) of every corkscrew copy whose positive pole lies in the previous stage. None of the sets $V_r$ meets the base interval $[0, 1]$ (in particular they miss the negative-pole anchor point $1$), and each $V_r$ is open in $B$ and pairwise disjoint for distinct $r \in \mathbb{R}$. Pulling back along the projection $\pi : Y \to B$ gives uncountably many pairwise disjoint nonempty open sets $\pi^{-1}(V_r)$ in $Y$, so $Y$ fails the countable chain condition. $\blacksquare$
