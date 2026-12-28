---
name: Small essential loops below the compact partition number
kind: general
concerns:
  properties: [t1, discrete, semilocally-simply-connected]
  operators: [two-open-points]
  spaces: [pseudocircle]
status: lean
lean: TopologyByExample.TwoOpenPoints.not_semiSimple_of_lt
---
## Statement

Let $X$ be a nondiscrete [$T_1$](../properties/t1.md) space
of cardinality less than the
[compact partition number](compact-partition-number.md).
Its [extension by two isolated points](../operators/two-open-points.md)
is not [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

Let $x$ be a nonisolated point of $X$. Every neighbourhood of $x$
in the extension contains a pseudocircle on $x$, another original
point $y$ and the two added points. Take an essential loop based
at $x$ in that pseudocircle, as in the
[countable case](two-open-points-countable-t1-semilocal.md).

Suppose this loop had a based nullhomotopy in the extension.
The inverse image of $X$ under the nullhomotopy is a closed
subset of the unit square, hence compact and Polish. It is
partitioned by the closed fibres over points of $X$. The
[small partition bound](small-closed-partitions-of-compact-polish-spaces.md)
shows that no connected component meets two of those fibres.
Thus the [clopen separation argument](two-open-points-compact-tests.md)
applies to the fibres over $x$ and $y$, giving a map from the
square to the pseudocircle with unchanged boundary values.
This contradicts essentiality of the loop. $\blacksquare$
