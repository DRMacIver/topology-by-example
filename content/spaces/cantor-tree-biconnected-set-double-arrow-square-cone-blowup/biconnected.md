---
value: true
status: lean
lean: TopologyByExample.LiphamConeDoubleArrow.DoubleArrowSquareCone.biconnectedSpace
---
## Proof

The set $G$ is a copy of $M \setminus \{p\}$, which is connected because
[every puncture of $M$ is connected](../cantor-tree-biconnected-set/has-dispersion-point.md). Since $G$ is dense,
$X$ is connected.

The fibres of $\pi \colon X \to M$ are totally disconnected: the fibre over $p$ is a copy of $F$, which
is totally disconnected, since the double arrow is [totally separated](../double-arrow/totally-separated.md), and the others are single points. So if $C_1, C_2 \subseteq X$ are connected sets
with at least two points, then $\pi(C_1)$ and $\pi(C_2)$ are connected sets with at least two points.
These [meet in $D$](../cantor-tree-biconnected-set/biconnected.md), and only one point of $X$ lies over each point of $D$. Hence $C_1$
and $C_2$ intersect, and $X$ is biconnected. $\blacksquare$
