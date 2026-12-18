---
value: true
status: lean
lean: instance
---
A set is compact exactly when its points have only finitely many
different parents, counting the root as its own parent.

Indeed, from a compact set choose one point per parent. Every subset
of the chosen points is closed, since it contains at most one child
of each parent. The chosen points form a closed discrete subspace
of the compact set, so there are only finitely many.

Conversely, within a single group of siblings every subset is compact.
As soon as one member of an open cover meets the subset it covers
all but finitely many of its points. With only finitely many parents,
two such groups per parent and possibly the root suffice.

In particular every subset of a compact set is compact, so intersections
of compact saturated sets are compact. $\blacksquare$
