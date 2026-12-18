---
name: Local path connectedness from a cut point in a locally orderable space
kind: implication
hypotheses: [locally-orderable, unique-sequential-limits, path-connected, has-cut-point]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.OrderedRecognition.cutLocalPath
---
## Statement

A [path connected](../properties/path-connected.md),
[locally orderable](../properties/locally-orderable.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
and a [cut point](../properties/has-cut-point.md) is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Write $X\setminus\{q\}=U\cup V$ as a separation. Every nonconstant
path traces out an [arc or a circle](locally-orderable-unique-sequential-limits-implies-abelian-fundamental-group.md).
The circle and the interior of any arc are open in $X$. Thus if a point
of a nonconstant path image has no neighbourhood in that image, the
image is an arc with that point as an endpoint.

A path from $U$ to $V$ contains $q$, which separates its image, so the
image is a neighbourhood of $q$. Now take $x\in U$ and suppose that
no path image is a neighbourhood of $x$. Join $x$ to $z\in V$ by a
path with image $A$. For arbitrary $y\in U$, extend the path from $z$
to $y$. The larger image is an arc with endpoint $x$. In the order
starting at $x$, the point $q$ lies between $x$ and $z$ and also
between $y$ and $z$. Thus $y$ lies between $x$ and $z$, so $y\in A$
by connectedness. This gives $U\subseteq A$, a contradiction. The same
argument applies in $V$.

Each point therefore has a locally path connected neighbourhood.
Shrinking inside that neighbourhood proves the assertion. $\blacksquare$
