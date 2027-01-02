---
name: 'Partial lifts from compact point closures in dimension at most one'
kind: implication
hypotheses: [compact-point-closures, local-path-homotopy, dim-at-most-one]
conclusion: partial-lifts
status: lean
lean: TopologyByExample.LiftedGroups.of_point_closures
---
## Statement

If $X$ has [dimension at most one](../properties/dim-at-most-one.md),
[compact point closures](../properties/compact-point-closures.md) and
[local homotopy of parallel paths](../properties/local-path-homotopy.md),
then $X$ admits [partial lifts of its fundamental groups](../properties/partial-lifts.md).

## Proof

Fix a basepoint $x$ and a finite subset $S$ of $\pi_1(X,x)$.
Choose representatives of the elements of $S$ and based homotopies
witnessing their products in $S$. The union $K$ of the images is
a continuous image of a finite disjoint union of intervals and
squares. This domain is compact and sequential.

The [bound for sequential images](dimension-one-bounded-sequential-images.md)
therefore supplies the hypothesis of the
[two shrinkings lemma](dimension-one-two-shrinkings.md) for $K$.
Refine the given path neighbourhoods by finitely many open sets
covering $K$ with no point belonging to more than two.
The [free group label construction](order-two-partial-lifts.md)
now gives the required lifts, since it only needs this refinement
on the chosen loops and homotopies. $\blacksquare$
