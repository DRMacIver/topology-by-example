---
name: 'Dense subspaces of size $\mathfrak c$ in which infinite sets accumulate at each of $\mathfrak c$ labels'
kind: general
concerns: {properties: [compact, t2, extremally-disconnected, countable-pi-weight, weight-at-most-c, cardinality-c]}
status: lean
lean: TopologyByExample.SpreadClosure.dense_marked
---
## Statement

Let $K$ be a nonempty [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
[extremally disconnected](../properties/extremally-disconnected.md)
space without isolated points, of [countable $\pi$-weight](../properties/countable-pi-weight.md)
and [weight at most $\mathfrak c$](../properties/weight-at-most-c.md),
and let $P$ be a set of size $\mathfrak c$. There are a dense subspace $Y$
of $K$ of size $\mathfrak c$ and a function $\ell:Y\to P$ such that every
infinite subset of $Y$ has, for each $p\in P$, an accumulation point
$y\in Y$ with $\ell(y)=p$. Moreover $Y$ contains a sequence of pairwise
disjoint sets whose closures in $Y$ have a common point, each of which
contains the closure in $Y$ of each of its countable subsets.

## Proof

The cardinality of $K$ is at most $2^{\mathfrak c}$ since a point
is determined by the basic neighbourhoods containing it. The
[accumulation point bound](spread-functions-dense-subspaces.md)
gives the reverse inequality, as $K$ is infinite. Use a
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
