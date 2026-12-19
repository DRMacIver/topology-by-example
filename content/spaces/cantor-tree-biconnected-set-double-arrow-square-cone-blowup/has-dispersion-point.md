---
value: false
status: lean
lean: TopologyByExample.LiphamConeDoubleArrow.DoubleArrowSquareCone.not_hasDispersionPoint
---
## Proof

No point disconnects $X$. If $z \in \Phi$, then $X \setminus \{z\}$ contains the dense connected
set $G$, so it is connected. Suppose $z \in G$ and $x = \pi(z)$. Then $G \setminus \{z\}$ is a copy of
$M \setminus \{p, x\}$. This set is connected: $M \setminus \{p\}$ is connected, and if
$M \setminus \{p, x\}$ were the union of disjoint nonempty relatively open sets $A$ and $B$, then
$A \cup \{x\}$ would be a connected set with at least two points missing the open set $B$, whereas
[every such subset of $M$ is dense](../cantor-tree-biconnected-set/biconnected.md). As $G \setminus \{z\}$ is dense in
$X \setminus \{z\}$, the latter is connected too. So no $X \setminus \{z\}$ is totally disconnected. $\blacksquare$
