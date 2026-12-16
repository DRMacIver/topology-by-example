---
name: Punctured pseudo-arc square
construction: base
lean:
  type: TopologyByExample.PseudoArcSquares.Punctured
  module: TopologyByExample.Spaces.PseudoArcSquares
forms:
  subject: the punctured pseudo-arc square
---
## Definition

Let $P$ be the plane [pseudo-arc](../pseudo-arc/index.md) and let
$a=(0,0)\in P$. Give
$$
X=P^2\setminus\{(a,a)\}
$$
the subspace topology from the product $P^2$.

## Description

The horizontal and vertical copies of $P$ make $X$ [connected](connected.md).
It has [no countable dispersion set](has-countable-dispersion-set.md),
yet [every path is constant](totally-path-disconnected.md).

The space is [metrizable](metrizable.md), [locally compact](locally-compact.md)
and [noncompact](compact.md). It is therefore
[completely metrizable](../../theorems/metrizable-weakly-locally-compact-implies-completely-metrizable.md)
and, by connectedness,
[σ-compact](../../theorems/connected-locally-compact-metrizable-implies-sigma-compact.md).
