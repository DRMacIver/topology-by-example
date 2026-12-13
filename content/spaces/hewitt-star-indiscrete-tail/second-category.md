---
value: false
status: lean
lean: TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.not_secondCategory
---
## Proof

The condensation $B$ is the countable union of the closed base interval $[0, 1]$ and the closed bands $B_n$ ($n \in \mathbb{Z}$). The base interval has empty interior in $B$ (every open neighbourhood of a point $t \in [0, 1]$ contains an interior point $s \in (0, 1)$ which is the positive pole of a corkscrew copy, so the neighbourhood meets corkscrew points outside $[0, 1]$). Each band $B_n$ also has empty interior in $B$ (any point in $\operatorname{int}(B_n)$ is the positive pole of a corkscrew copy whose positive tail at layer $m = \max(N, |n| + 3)$ and coordinate $(0, 2)$ lies outside $B_n$). Since the topology on $Y$ is the pullback along the surjection $\pi : Y \to B$, the preimage of any closed nowhere dense subset of $B$ is closed and nowhere dense in $Y$. Thus $Y$ is a countable union of nowhere dense closed sets, hence meagre. $\blacksquare$
