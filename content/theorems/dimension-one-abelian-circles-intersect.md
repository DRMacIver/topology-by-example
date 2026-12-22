---
name: Disjoint circles obstruct an abelian fundamental group in dimension one
kind: general
status: lean
lean: TopologyByExample.PolishSpaces.circles_intersect
---
## Statement

In a path connected normal Hausdorff space of
[covering dimension at most one](../properties/dim-at-most-one.md)
with [abelian fundamental group](../properties/abelian-fundamental-group.md),
any two [simple closed curves](no-circle-unique-arcs.md) meet.

## Proof

Suppose $C$ and $D$ are disjoint circles in $X$. Choose disjoint open
neighbourhoods $U$ and $V$ of them. On $C$ take a homeomorphism to the unit
circle, and give it the constant value $1$ outside $U$. This defines a
continuous map on the closed set $C\cup (X\setminus U)$.
[Extend it](circle-extension-dimension-one.md) to $X$, and do the same
for $D$ and $V$.

At each point at least one of the two maps takes the value $1$. Hence the
pair defines a map to the wedge of two circles. On fundamental groups the
image is an abelian subgroup of a free group. By the Nielsen–Schreier theorem
it is free, so it is cyclic. But the two winding numbers map this image onto
$\mathbb Z^2$. Indeed, travelling once round $C$ and once round $D$ gives
the two standard generators, after joining the loops to a common base
point by paths. This contradicts cyclicity. $\blacksquare$
