---
value: true
status: lean
lean: TopologyByExample.Telophase.locallyPathConnectedSpace
---
We show that every neighbourhood $N$ of a point $q = \varphi_k(t)$ contains a path connected
neighbourhood of $q$. Each map $\varphi_k$ is continuous, and it maps open sets to open sets: for
$V$ open in $I$, $\varphi_l^{-1}(\varphi_k(V))$ is $V$ for $l = k$ and $V \setminus \{1\}$
otherwise. The set $\varphi_k^{-1}(N)$ is a neighbourhood of $t$ in $I$, which is
[locally path connected](../unit-interval/locally-path-connected.md), so it contains an open path
connected set $V$ containing $t$. Then $\varphi_k(V)$ is open, contains $q$, lies in $N$ and is
path connected, as a continuous image of a path connected set. $\blacksquare$
