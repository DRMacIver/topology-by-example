---
name: Dense subspaces with continuum many accumulation labels
kind: general
concerns: {properties: [compact, t2, extremally-disconnected, countable-pi-weight, weight-at-most-c, cardinality-c]}
status: lean
lean: TopologyByExample.SpreadClosure.dense_marked
---
## Statement

Let $K$ be a nonempty compact Hausdorff extremally disconnected
space without isolated points, of [countable $\pi$-weight](../properties/countable-pi-weight.md)
and [weight at most $\mathfrak c$](../properties/weight-at-most-c.md).
There is a dense subspace $Y$ of size $\mathfrak c$ with a labelling
by any prescribed set of size $\mathfrak c$ such that every infinite
subset of $Y$ accumulates in every layer. One may at the same time
require a sequence of disjoint countably closed subsets of $Y$ whose
closures have a common point.

## Proof

The cardinality of $K$ is at most $2^{\mathfrak c}$ since a point
is determined by the basic neighbourhoods containing it. The
[accumulation point bound](spread-functions-dense-subspaces.md)
gives the reverse inequality. Use a
[spread function with the required labels](spread-functions-full-labels.md)
on $K$.

Since $K$ is an [F-space](extremally-disconnected-implies-f-space.md),
it [contains a copy of $\beta\mathbb N$](f-space-compact-t2-infinite-implies-contains-beta-nat.md).
Choose [disjoint countably closed sets](beta-nat-disjoint-countably-closed.md)
with a common adherent point. Start with the
[points needed to retain these sets](countably-closed-obstruction-small-subspaces.md)
and one point from each member of a countable $\pi$-base.
Then [close under witnesses](spread-functions-small-closure.md)
with $\kappa=\mathfrak c$. This gives a dense set $Y$ of size at
most $\mathfrak c$. It is infinite since $K$ is infinite and
Hausdorff. Its labels therefore exhaust the prescribed set, giving
the reverse bound. $\blacksquare$
