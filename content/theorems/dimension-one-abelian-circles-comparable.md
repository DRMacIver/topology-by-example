---
name: "Comparing embedded circles using the fundamental group"
kind: general
concerns: {properties: [dim-at-most-one, abelian-fundamental-group, path-connected, normal, t2], spaces: [circle]}
status: lean
lean: TopologyByExample.PolishSpaces.circles_comparable
---
## Statement

In a path connected normal Hausdorff space of
[dimension at most one](../properties/dim-at-most-one.md) with
[abelian fundamental group](../properties/abelian-fundamental-group.md),
any two embedded circles are comparable by inclusion.

## Proof

Suppose $C$ and $D$ are embedded circles in $X$, each with a point
outside the other. Separate these points by disjoint open neighbourhoods
$U,V$ with $U$ missing $D$ and $V$ missing $C$. Fix a parametrisation
of each circle.

Take a [degree-one map](circle-supported-degree-one.md) $C\to S^1$
equal to $1$ off $U$. Setting it equal to $1$ on $X\setminus U$
gives a continuous map on the closed set $C\cup(X\setminus U)$.
By [circle extension](circle-extension-dimension-one.md) it extends
to $X$. Do the same for $D,V$. The two maps are never simultaneously
different from $1$, so together they define a map to the figure eight
$(S^1\times\{1\})\cup(\{1\}\times S^1)$.

The image of the fundamental group in the [free group of the figure
eight](../spaces/figure-eight/finitely-generated-fundamental-group.md) is abelian and, by Nielsen–Schreier, free. It is therefore cyclic.
But its two winding numbers give a surjection onto $\mathbb Z^2$.
Going once round $C$ gives $(1,0)$ and going once round $D$ gives
$(0,1)$. Joining both loops to a common base point by paths leaves
the winding numbers unchanged. This contradicts cyclicity. $\blacksquare$
