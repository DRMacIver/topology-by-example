---
name: 'Multiplicity two on finite families of simplices in spaces with compact point closures'
kind: general
concerns:
  properties: [compact-point-closures, dim-at-most-one]
status: lean
lean: TopologyByExample.CompactPointClosures.supports
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md)
and [compact point closures](../properties/compact-point-closures.md).
Choose an open neighbourhood $W_x$ of each point $x\in X$.
Given finitely many singular simplices in a fixed degree, their
images can be covered by a finite family of open subsets of $X$,
each contained in some $W_x$, with no point of $X$ in more than
two members.

## Proof

Take the disjoint union of the domains of the simplices and map
it into $X$ by the given simplices. Its image is the union in
question. The domain is compact and metrisable, hence sequential.
The [bound for sequential images](dimension-one-bounded-sequential-images.md)
gives the hypothesis of the [two shrinkings lemma](dimension-one-two-shrinkings.md),
which supplies the desired open sets. $\blacksquare$
