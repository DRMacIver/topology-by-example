---
value: false
status: lean
lean: TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.not_sigmaLocallyFiniteBase
---
Suppose $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ is a $\sigma$-locally finite basis. For each $t \in [0, 1]$, choose $B_t \in \mathcal{B}$ containing $(t, 1)$ and contained in $\{(t, 1)\} \cup [0, 1] \times \{0\}$, so the sets $B_t$ are pairwise distinct and each contains an open Euclidean interval $(p_t, q_t) \times \{0\}$ around $t$ with rational endpoints. By the pigeonhole principle, uncountably many $t$ share the same layer $\mathcal{B}_n$ and the same rational interval $(p, q)$, contradicting local finiteness of $\mathcal{B}_n$ at any point $(s, 0)$ with $s \in (p, q)$. $\blacksquare$
