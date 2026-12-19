---
value: true
status: lean
lean: TopologyByExample.LiphamAmalgam.AmalgamSorgenfrey.baireSpace
---
## Proof

The space $Y$ is [completely metrizable](../cantor-tree-metric-amalgam/completely-metrizable.md) and $P$ is closed, so $Y\setminus P$ is a Baire space. The sets $c_b(Y\setminus P)$, $b\in B$, are open, pairwise disjoint and homeomorphic to $Y\setminus P$, so their union $G$ is a Baire space. Moreover $G$ is dense: if $W$ is a nonempty open set, then $c_b^{-1}(W)$ is a nonempty open subset of $Y$ for some $b$, and it is not contained in $P$, because $P$ is closed and discrete while the connected metric space $Y$ has no isolated points. Since [a space with a dense open Baire subspace is a Baire space](../../theorems/baire-dense-open-subspace.md), $X$ is a Baire space. $\blacksquare$
