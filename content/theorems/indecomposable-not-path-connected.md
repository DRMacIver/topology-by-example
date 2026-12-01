---
name: Nondegenerate metric indecomposable continua are not path connected
kind: general
status: lean
lean: TopologyByExample.IndecomposableSpace.not_pathPreconnectedSpace
references:
- source: nadler-continuum-theory
  locator: 11.15, p. 204; 6.18–6.19, pp. 96–97
---
## Statement

A nondegenerate compact connected second countable Hausdorff
indecomposable space is not path connected.

## Proof

Every path has compact connected image. Its image is proper: otherwise
the path would be a continuous surjection from $[0,1]$, making the
Hausdorff target a quotient of a compact locally connected space and
therefore [locally connected](compact-locally-connected-image.md).
This contradicts
[indecomposability](indecomposable-not-locally-connected.md).

Thus the endpoints of every path belong to the same
[composant](composants-dense.md). If the space were path connected, the
composant of any fixed point would be the whole space, contradicting
[properness of composants](indecomposable-composants-proper.md).
$\blacksquare$
