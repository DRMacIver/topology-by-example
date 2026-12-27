---
name: 'Strong star-Lindelöfness of private stars'
kind: transfer
operator: private-star
rule: iff-all
property: strongly-star-lindelof
status: lean
lean: TopologyByExample.StarCover.PointStar.privateStar_iff
---
## Statement

The [private star](../operators/private-star.md) $S(X)$ of $X$ is
[strongly star-Lindelöf](../properties/strongly-star-lindelof.md) if and only if $X$ is.

## Proof

*From $X$ to $S(X)$.* The [private extension](private-extension-strongly-star-lindelof.md)
$P(X)$ has the same property as $X$. Restrict an open cover of $S(X)$
to $P(X)$ and take a countable set of points with full star there.
Adding the root gives a selection with full star in $S(X)$.

*From $S(X)$ to $X$.* If $X$ is empty the conclusion holds vacuously.
Otherwise project $P(X)$ onto $X$, sending the root to an arbitrary
point of $X$. This map is continuous on the open subspace $P(X)$ and
maps the closed copy of $X$ onto $X$. Apply the [closed set criterion](point-star-continuity-near-closed-sets.md). $\blacksquare$
