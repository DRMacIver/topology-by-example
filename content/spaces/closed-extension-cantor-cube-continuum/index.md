---
name: 'Closed extension of the Cantor cube of weight $\mathfrak c$'
construction:
  operator: closed-extension
  args: [cantor-cube-continuum]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.CantorCubeContinuum.closed_nontrivial}
lean:
  type: 'TopologyByExample.ClosedExtension TopologyByExample.CantorCubeContinuum.Space'
  module: TopologyByExample.Spaces.TransversalCubeExtensions
forms:
  subject: 'the closed extension of the Cantor cube of weight $\mathfrak c$'
---
## Definition

Let $C=\{0,1\}^{\mathbb R}$ be the
[Cantor cube of weight $\mathfrak c$](../cantor-cube-continuum/index.md).
Its [closed extension](../../operators/closed-extension.md) is
$C^+=C\cup\{p\}$, with $p\notin C$. Its open sets are the empty
set and the sets $V\cup\{p\}$ with $V$ open in $C$. In particular
$\{p\}$ and $C^+$ are open. Any union or finite intersection of open sets has open trace on $C$
and contains $p$ whenever it is nonempty.

## Description

The cube is [compact](../cantor-cube-continuum/compact.md), so
[its closed extension is compact](../../theorems/closed-extension-compact.md).
Every nonempty open set contains $p$, so $p$ is
[generic](../../theorems/closed-extension-has-generic-point.md)
and $C^+$ is [connected](../../theorems/closed-extension-path-connected.md).
Removing $p$ leaves a
[disconnected, totally disconnected subspace](results/puncture.md).
Hence $p$ is both a
[cut point](../../theorems/closed-extension-disconnected-has-cut-point.md)
and a [dispersion point](../../theorems/closed-extension-dispersion-point.md).
Thus $C^+$ is [biconnected](../../theorems/dispersion-point-implies-biconnected.md).

By the [large product theorem](../../theorems/transversal-grid-product.md)
and [$\mathfrak b\le\mathfrak c$](../../theorems/bounding-number-bounds.md),
both dichotomies fail on $C$. The closed extension preserves
[failure of the full dichotomy](../../theorems/closed-extension-full-transversal-dichotomy.md)
and [failure of the partial dichotomy](../../theorems/closed-extension-partial-transversal-dichotomy.md).
In $C^+$
[only $p$ satisfies either one](results/neighbourhoods.md), even
when each point is tested in its own neighbourhoods.
