---
value: true
status: lean
lean: TopologyByExample.LiphamCone.AmalgamRatCone.biconnectedSpace
---
## Proof

*$Z$ is connected.* Every finite puncture of $X$
[is connected](../cantor-tree-metric-amalgam/biconnected.md), so $\Gamma$, a
homeomorphic copy of $X \setminus \{p\}$, is connected. It is dense in $Z$.

*Two connected subsets with at least two points meet.* The fibres of $\pi$ are
single points except for $\pi^{-1}(p) = \mathbb{Q}$, which is totally
disconnected. Hence if $A \subseteq Z$ is connected and has at least two points,
then $\pi(A)$ is a connected subset of $X$ with at least two points. Let $B$ be
another such set. The sets $\pi(A)$ and $\pi(B)$
[have a common point $e$ in the core $D$](../cantor-tree-metric-amalgam/biconnected.md).
Since $e \ne p$, the fibre over $e$ is a single point, which therefore lies in
both $A$ and $B$. $\blacksquare$
