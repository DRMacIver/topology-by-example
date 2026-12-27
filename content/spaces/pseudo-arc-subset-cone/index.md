---
name: Weighted subset cone of the pseudo-arc
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.PseudoArcSubsetCone.Bare.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.PseudoArcSubsetCone.Bare.nontrivial}
lean:
  type: TopologyByExample.PseudoArcSubsetCone.Bare
  module: TopologyByExample.Spaces.PseudoArcSubsetCone
forms:
  subject: the weighted subset cone of the pseudo-arc
---
## Definition

Let $C$ be the [pseudo-arc](../pseudo-arc/index.md) with its plane
maximum metric, and fix a point $p\in C$. Take all pairs $(s,K)$
with $0\le s\le1$ and $K$ a compact subset of $C$ containing $p$.
Require that for every $\varepsilon>0$ and every finite $A\subseteq K$
outside the closed $\varepsilon$-ball about $p$,
$$
|A|\varepsilon\le s.
$$
Use the subspace topology from the product of $[0,1]$ and the
[Vietoris space](../../theorems/weighted-sets-closed.md) of compact
subsets of $C$. Collapse all pairs at height one to a single *apex*.
This gives the [weighted subset cone](../../theorems/weighted-subset-cone.md)
$X_0$. The *support* of a point below the apex is its second coordinate
$K$. The points with support $\{p\}$ and the apex form the *spine*.

## Description

This is a [compact](compact.md) [metrizable](metrizable.md)
[contractible](contractible.md) space of
[dimension greater than one](dim-at-most-one.md) with the
[fixed-point property](fixed-point-property.md). It
[fails local connectedness](locally-connected.md).

All points except the apex are [pseudo-unstable](results/pseudo-locus.md).
Only the [lower endpoints of the rays](results/homotopy-locus.md)
are homotopically unstable. In particular, an
[interior point of the spine](results/spine.md) separates the two
notions. At such a point, attaching an interval to the bottom
[changes pseudo-instability](../extended-pseudo-arc-subset-cone/results/contrast.md)
while preserving an open neighbourhood.
