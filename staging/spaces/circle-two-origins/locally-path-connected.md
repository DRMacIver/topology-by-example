---
value: true
status: lean
lean: TopologyByExample.CircleTwoOrigins.locallyPathConnectedSpace
---
We show that every neighbourhood $N$ of a point $q = \varphi_k(z)$ contains a path connected
neighbourhood of $q$. Each map $\varphi_k$ is continuous, being the composite of the inclusion
of $S^1 \times \{k\}$ in $S^1 \times \{0, 1\}$ and the quotient map, and it maps open sets to open
sets: for $V$ open in $S^1$, $\varphi_l^{-1}(\varphi_k(V))$ is $V$ for $l = k$ and
$V \setminus \{1\}$ otherwise. The set $\varphi_k^{-1}(N)$ is a neighbourhood of $z$ in the circle,
which is [locally path connected](../circle/locally-path-connected.md), so it contains an open path
connected set $V$ containing $z$. Then $\varphi_k(V)$ is open, contains $q$, lies in $N$ and is
path connected, as a continuous image of a path connected set. $\blacksquare$
