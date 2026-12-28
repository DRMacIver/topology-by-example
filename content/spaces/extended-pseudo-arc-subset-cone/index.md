---
name: Weighted subset cone of the pseudo-arc with an added interval
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.PseudoArcSubsetCone.Extended.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.PseudoArcSubsetCone.Extended.nontrivial}
lean:
  type: TopologyByExample.PseudoArcSubsetCone.Extended
  module: TopologyByExample.Spaces.PseudoArcSubsetCone
forms:
  subject: the weighted subset cone of the pseudo-arc with an added interval
---
## Definition

Take the [weighted subset cone of the pseudo-arc](../pseudo-arc-subset-cone/index.md)
and attach $[-1,0]$ by identifying its right endpoint with the point
$(0,\{p\})$ at the bottom of the spine. Equivalently, use the
[weighted subset cone](../../theorems/weighted-subset-cone.md) $X_{-1}$
of the same pointed [pseudo-arc](../pseudo-arc/index.md). For
$-1\le s\le0$ the [admissibility bound](../../theorems/weighted-sets-closed.md)
is zero, forcing the support to be $\{p\}$. In the common coordinates
the original cone and the added interval are closed and meet just at
height zero, giving the stated attachment topology. Write $\sigma(s)$
for the point of the extended spine of height $s$.

## Description

The space is [compact](compact.md), [metrizable](metrizable.md),
[contractible](contractible.md) and
[not locally connected](locally-connected.md). It has
[dimension greater than one](dim-at-most-one.md) and the
[fixed-point property](fixed-point-property.md).

The [pseudo-unstable points form a $G_\delta$](results/pseudo-locus.md).
On the spine, [only the lower endpoint](results/spine.md) is
pseudo-unstable. At strictly positive heights below one the same
spine points were [pseudo-unstable before the attachment](results/contrast.md).
The [homotopically unstable points](results/homotopy-locus.md) are
exactly the lower endpoints of the rays.
