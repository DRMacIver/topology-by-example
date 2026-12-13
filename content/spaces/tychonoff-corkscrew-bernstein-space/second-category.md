---
value: false
status: lean
lean: TopologyByExample.MediumCluster7MainClosures.TychonoffCorkscrewBernsteinSpace.not_secondCategory
---
## Proof

The vertex set $V$ is closed in the complete Bernstein space and has empty interior (every open neighbourhood of a vertex meets incident open edges), so $V$ is nowhere dense. Bernstein's connected set $B$ is meagre in itself, so its open subspace $B^\circ$ is a countable union $\bigcup_{k \in \mathbb{N}} N_k$ of subsets nowhere dense in $B^\circ$. For each $k$, the union $M_k = \bigcup_{e \in E} (e \times N_k)$ is nowhere dense in the complete Bernstein space: any nonempty open set meets some open edge $e \times B^\circ$ in a nonempty open subset, which in turn meets $e \times (B^\circ \setminus \overline{N_k})$. Thus the whole space $V \cup \bigcup_{k \in \mathbb{N}} M_k$ is a countable union of nowhere dense sets, so it is meagre. $\blacksquare$
