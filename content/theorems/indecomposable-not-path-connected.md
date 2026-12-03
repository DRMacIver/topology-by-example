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

A nondegenerate compact connected
[second-countable](../properties/second-countable.md)
[Hausdorff](../properties/t2.md) indecomposable space is not
[path connected](../properties/path-connected.md).

## Proof

Every path $p : I \to X$ has compact connected image. Its image is proper:
otherwise $p$ would be a continuous surjection from the compact locally
connected space $I$ onto the Hausdorff space $X$, making $X$
[locally connected](compact-locally-connected-image.md) and contradicting
[indecomposability](indecomposable-not-locally-connected.md).

Thus the endpoints of every path belong to the same
[composant](composants-dense.md). If $X$ were path connected, the composant of
any fixed point would be all of $X$, contradicting
[properness of composants](indecomposable-composants-proper.md).
$\blacksquare$
