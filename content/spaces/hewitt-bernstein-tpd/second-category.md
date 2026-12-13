---
value: false
status: lean
lean: TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.not_secondCategory
---
## Proof

The space is the countable union of its closed bands $B_n$ ($n \in \mathbb{Z}$). Each band $B_n$ has empty interior: if $z \in \operatorname{int}(B_n)$, let $j$ be the index of the corkscrew copy attaching $(z, z)$ at its positive pole; since $\operatorname{int}(B_n)$ is open, it contains all layers $m \ge N$ of copy $j$ for some $N$. Choosing $m = \max(N, |n| + 3)$ gives a point of copy $j$ at layer $m$ with level coordinate $b_0$ (outside the gluing sets) lying in $B_n$, contradicting that every point of $B_n$ has layer at most $|n| + 1$. Thus the space is a countable union of nowhere dense closed sets, hence meagre. $\blacksquare$
