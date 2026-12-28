---
name: 'A point-finite base gives σ-discreteness in a $\Delta$-space'
kind: implication
hypotheses: [delta-set-space, point-finite-base]
conclusion: sigma-discrete
status: lean
lean: TopologyByExample.DeltaSetSpace.sigmaDiscrete
---
## Statement

Every [$\Delta$-space](../properties/delta-set-space.md) with a
[point-finite base](../properties/point-finite-base.md) is
[σ-discrete](../properties/sigma-discrete.md).

## Proof

Let $N(x)$ be the finite set of basic open sets containing $x$.
All points with the same $N(x)$ lie in the closure of $\{x\}$,
which is [finite](delta-set-space-finite-closures.md). For each
possible value of $N(x)$ label the points giving that value by
distinct natural numbers.

Group the points according to the pair consisting of $|N(x)|$ and
the label of $x$. In each group, the open set $\bigcap N(x)$
isolates $x$. Indeed, if $y$ belongs to the intersection and the
same group, then $N(x)\subseteq N(y)$. These finite sets have the
same size, so they agree. The common label now gives $x=y$.
Thus countably many discrete subspaces cover the space. $\blacksquare$
