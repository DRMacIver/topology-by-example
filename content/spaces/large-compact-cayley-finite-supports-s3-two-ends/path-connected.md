---
value: true
status: lean
lean: TopologyByExample.Cayley.Compact.Ends.large_pathPreconnected
lean_proof: >-
  TopologyByExample.Cayley.Compact.Ends.large_pathPreconnected (TopologyByExample.Cayley.FiniteSupports × TopologyByExample.Cayley.Triangle) TopologyByExample.Cayley.Compact.Ends.Pair
---
In the [original network](../compact-cayley-finite-supports-s3-two-ends/index.md) $X$, with the notation of its definition, every source vertex $v\in B$ is joined to every target vertex $w\in B$ by an edge. Indeed, the set $R$ is closed in the compact space $B\times B\times C$, so its projection to $B\times B$ is closed. Since $H$ is infinite, $G=H\times F$ is dense in $B=H^*\times F$. So this projection contains the dense set $G\times G$, and it is all of $B\times B$. So $X$ is path connected by the theorem on [compact networks of rigid squares](../../theorems/compact-rigid-square-networks.md). Attaching the copies of $K$ [preserves path connectedness](../../theorems/attached-large-rigid-continua.md). $\blacksquare$
