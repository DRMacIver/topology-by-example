---
value: true
status: lean
lean: TopologyByExample.Cayley.weak_locallyPathConnected
lean_proof: >-
  TopologyByExample.Cayley.weak_locallyPathConnected
    (TopologyByExample.Cayley.FiniteSupports × TopologyByExample.Cayley.Triangle) 0 ℝ
---
The [rigid square](../rigid-square/index.md) $K$ is
[compact](../rigid-square/compact.md) and [metrizable](../rigid-square/metrizable.md),
hence completely metrizable, and it is
[locally connected](../rigid-square/locally-connected.md). So
[$K$ is locally path connected](../../theorems/completely-metrizable-locally-connected-implies-locally-path-connected.md).

Let $O$ be an open subset of the network and $C$ a path component of $O$. We show
that $C$ is open. Let $i$ be the inclusion of $K$ as an edge and let $x\in i^{-1}(C)$.
Then $x$ has a path connected neighbourhood $N\subseteq i^{-1}(O)$ in $K$. The set
$i(N)$ is path connected, lies in $O$ and meets $C$, so $i(N)\subseteq C$. Hence
$i^{-1}(C)$ is open in $K$. This holds for every edge, so $C$ is open in the weak
topology. The path components of open sets are therefore open, and the network is
locally path connected. $\blacksquare$
