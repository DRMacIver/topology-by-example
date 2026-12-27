---
name: 'No homotopy domination by the Hawaiian earring'
status: lean
lean: TopologyByExample.MandelbrotBoundary.not_homotopic_id_of_earring
order: 32
---
## Statement

If $f:B\to E$ and $g:E\to B$ are continuous, with $E$ the
[Hawaiian earring](../../hawaiian-earring/index.md), then $gf$ cannot
be homotopic to the identity of $B$.

## Proof

Suppose there were such a homotopy. As in the
[small circles argument](../../../theorems/small-circles-homotopy-equivalences.md),
$gf$ would fix every point with arbitrarily small circles and $f$ would
send each such point to one with the same property. This part of the
argument uses only the homotopy for $gf$. Every point of $B$ has
[small circles](small-circles.md), while $E$ has
[only one such point](../../hawaiian-earring/results/wild-point.md).
Thus $f$ would be constant and $gf$ the identity on a space containing
the [distinct points](perfect.md) $-2$ and $1/4$. $\blacksquare$
