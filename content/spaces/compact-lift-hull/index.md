---
name: Cofinite-point extension of the ultrafilter lift space
construction:
  operator: cofinite-point
  args: [lift-hull]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofinitePoint TopologyByExample.LiftHull.Point
  module: TopologyByExample.Spaces.LiftHull.Examples
forms:
  subject: the cofinite-point extension of the ultrafilter lift space
---
## Definition

Take the [ultrafilter lift space](../lift-hull/index.md) $X$ as an
open subspace and add a point $p$ whose open neighbourhoods are
the cofinite subsets of $X\cup\{p\}$ containing $p$. This gives the
[cofinite-point extension](../../operators/cofinite-point.md) since
$X$ is [$T_1$](../lift-hull/t1.md).

## Description

The extension is [compact](../../theorems/cofinite-point-compact.md),
[$T_1$](../../theorems/cofinite-point-t1.md),
[coherent](coherent.md) and
[core-compact](../../theorems/cofinite-point-core-compact.md).
It [fails local compactness](../../theorems/cofinite-point-locally-compact.md)
because its open subspace $X$ is
[nowhere locally compact](../lift-hull/nowhere-locally-compact.md).

It has [cardinality $2^{\mathfrak c}$](../../theorems/cofinite-point-cardinality-2-to-c.md)
and [countable $\pi$-weight](../../theorems/cofinite-point-countable-pi-weight.md).
It is [hyperconnected](../../theorems/cofinite-point-hyperconnected.md)
and [fails the Baire property](../../theorems/cofinite-point-baire.md).
It has neither [countable tightness](../../theorems/cofinite-point-countable-tightness.md)
nor [countable pseudocharacter](../../theorems/cofinite-point-gdelta-points.md).
