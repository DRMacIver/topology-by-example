---
value: true
status: lean
lean: TopologyByExample.HewittBernsteinTPD.locallyConnectedSpace
---
Every open Euclidean ball in the open upper half-plane intersects $B$ in a connected set, and every point $(x, 0)$ of the $x$-axis lies in the closure of each tangent disc intersected with $B$. Hence $L$ is connected and locally connected, and consequently the corkscrew $T$ built from copies of $L$ is locally connected.

Let $U \subseteq X$ be open and let $x \in U$. Write $C$ for the connected component of $x$ in $U$. We show that $C$ is open in $X$, that is, $c_i^{-1}(C)$ is open in $T$ for every $i \in \mathbb{R}$. Fix $i \in \mathbb{R}$ and $t \in c_i^{-1}(C)$. Then $c_i(t) \in C \subseteq U$, so $c_i^{-1}(U)$ is an open neighbourhood of $t$ in $T$. Because $T$ is locally connected, there is an open connected neighbourhood $V$ of $t$ in $T$ with $V \subseteq c_i^{-1}(U)$. Its continuous image $c_i(V)$ is a connected subset of $U$ containing $c_i(t) \in C$, so $c_i(V) \subseteq C$, giving $V \subseteq c_i^{-1}(C)$. Thus every connected component of every open set is open, so $X$ is locally connected. $\blacksquare$
