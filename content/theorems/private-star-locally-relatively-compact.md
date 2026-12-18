---
name: Local relative compactness of private stars
kind: transfer
operator: private-star
clauses:
  - [~result.locally-relatively-compact, arg1.compact]
  - [~arg1.compact, result.locally-relatively-compact]
status: lean
lean: TopologyByExample.PrivateStar.locallyRelativelyCompact_iff
lean_proof: >-
  ⟨TopologyByExample.PrivateStar.locallyRelativelyCompact_iff.mp,
  TopologyByExample.PrivateStar.locallyRelativelyCompact_iff.mpr⟩
---
## Statement

The [private star](../operators/private-star.md) is locally relatively
compact if and only if $X$ is compact.

## Proof

Every neighbourhood of $x\in X$ meets $R$ at $x_1$. Thus the closure
of every neighbourhood of $r$ contains the closed copy of $X$.
If one such closure is compact, then $X$ is compact. Conversely, when
$X$ is compact the [whole star](private-star-compact.md) is a
neighbourhood with compact closure at every point. $\blacksquare$
