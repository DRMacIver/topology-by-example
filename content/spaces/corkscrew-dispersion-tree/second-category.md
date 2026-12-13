---
value: false
status: lean
lean: TopologyByExample.MediumCluster7MainClosures.CorkscrewDispersionTreeUnit.not_secondCategory
---
## Proof

The tree is the union of the apex singleton, the base singleton, and countably many closed bands $B_n$ ($n \in \mathbb{Z}$). Since the space is connected and nontrivial, singletons are closed with empty interior, hence nowhere dense. Each band $B_n$ is closed and has empty interior: any point $z \in \operatorname{int}(B_n)$ is the negative pole of a corkscrew copy $C_z$ attached at $z$, so an open neighbourhood of $z$ inside $B_n$ must contain all layers $m \le M$ of $C_z$ for some $M$; choosing $m \le \min(M - 1, n - 2)$ yields a point of $C_z$ at layer $m$ lying in $B_n$, contradicting that every point of $B_n$ has slot at least $n - 1$. Therefore the space is a countable union of nowhere dense closed sets, hence meagre. $\blacksquare$
