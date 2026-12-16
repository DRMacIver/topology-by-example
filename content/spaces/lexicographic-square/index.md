---
name: Lexicographically ordered unit square
aliases: [lexicographic unit square, lexicographic ordering on the unit square]
cross_ids:
  steen-seebach: [48]
  pi-base: S000041
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.LexicographicSquare
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
forms:
  subject: the lexicographically ordered unit square
---
## Definition

The underlying set is $I^2 = [0, 1] \times [0, 1]$, ordered lexicographically:
$(a, b) < (c, d)$ iff $a < c$, or $a = c$ and $b < d$. The topology is the order
topology, with subbase the open rays $\{s : s < q\}$ and $\{s : s > q\}$ for
$q \in I^2$. The open intervals $(p, q) = \{r : p < r < q\}$ together with the
open rays form a base.

## Description

The space is [compact](complete-linearly-orderable.md),
[first countable](first-countable.md) and
[Hausdorff](complete-linearly-orderable.md) but
[not separable](countable-chain-condition.md): the vertical segments
$\{x\} \times (0, 1)$, $x \in I$, are uncountably many pairwise disjoint
nonempty open sets. So compactness and first countability
together do not imply separability. Being compact, the space is Lindelöf, since
[compact spaces are σ-compact](../../theorems/compact-implies-sigma-compact.md) and
[σ-compact spaces are Lindelöf](../../theorems/sigma-compact-implies-lindelof.md).
Since
[Lindelöf metrizable spaces are separable](../../theorems/lindelof-metrizable-implies-separable.md),
it is not metrizable, so a compact Hausdorff space need not be metrizable.

The square is [connected](connected.md) and
[locally connected](locally-connected.md), but
[not path connected](path-connected.md):
[two points are joined by a path exactly when they have the same first coordinate](results/joined-iff-same-first-coordinate.md).
So a compact, connected, locally connected Hausdorff space need not be path
connected.
