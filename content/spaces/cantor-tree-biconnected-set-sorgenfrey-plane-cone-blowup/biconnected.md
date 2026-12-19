---
value: true
status: lean
lean: TopologyByExample.LiphamCone.SorgenfreyPlaneCone.biconnectedSpace
---
## Proof

*$Z$ is connected.* Every puncture of $M$
[is connected](../cantor-tree-biconnected-set/has-dispersion-point.md), so
$\Gamma$, a homeomorphic copy of $M \setminus \{p\}$, is connected. It is dense
in $Z$.

*Two connected subsets with at least two points meet.* The fibres of $\pi$ are
single points except for $\pi^{-1}(p) = F$, which is totally disconnected. Hence
if $A \subseteq Z$ is connected and has at least two points, then $\pi(A)$ is a
connected subset of $M$ with at least two points. Let $B$ be another such set.
The sets $\pi(A)$ and $\pi(B)$
[have a common point $e$ in the core $D$](../cantor-tree-biconnected-set/biconnected.md).
Since $e \ne p$, the fibre over $e$ is a single point, which therefore lies in
both $A$ and $B$. $\blacksquare$
