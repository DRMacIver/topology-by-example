---
value: true
status: lean
lean: TopologyByExample.LiphamPort.PortOmegaOnePlusOne.biconnectedSpace
---
## Proof

Each $\iota_b(Y)$ is connected, these sets cover $X$, and all of them contain $K$.
So $X$ is connected.

The projection $\pi$ has totally disconnected fibres. The fibre over $y_0$ is $B$, which is
totally disconnected, since every nonempty set of ordinals has a least element, isolated in it. The fibre over $k \in K$ is the single point $k$. The fibre over
$y \notin P$ is discrete, since the open set $\iota_b(Y \setminus P)$ contains only one of its points.

Hence if $C_1, C_2 \subseteq X$ are connected sets with at least two points, then $\pi(C_1)$ and
$\pi(C_2)$ are connected sets with at least two points. Two such subsets of $Y$
[meet in $K$](../cantor-tree-metric-amalgam/biconnected.md), and over $k \in K$ lies only the point
$k$. So $C_1$ and $C_2$ have a common point in $K$. In particular $X$ is not the union of two disjoint
connected sets with at least two points each. $\blacksquare$
