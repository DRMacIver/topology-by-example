---
value: false
status: lean
lean: TopologyByExample.SplitIntervalPseudoArc.not_locallyConnectedSpace
---
## Proof

The continuous surjection $h:X\to P$ is closed since $X$ is
[compact](compact.md) and $P$ is Hausdorff. Thus it is a quotient map. If $X$
were locally connected, then so would be $P$. Indeed, for an open set $U$ in
$P$ and a connected component $C$ of $U$, the set $h^{-1}(C)$ is a union of
components of $h^{-1}(U)$, since the image of each such component is connected.
Local connectedness would make these components open, hence $h^{-1}(C)$ and
$C$ would be open. But the [pseudo-arc is not locally connected](../pseudo-arc/locally-connected.md).
$\blacksquare$
