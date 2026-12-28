---
name: Point-countable bases in spaces of countable spread
kind: implication
hypotheses: [countable-spread, point-countable-base]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.HasPointCountableBase.weight_of_countableSpread
---
## Statement

A space of [countable spread](../properties/countable-spread.md)
with a [point-countable base](../properties/point-countable-base.md)
has [weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

In fact any point-countable family $\mathcal B$ of nonempty open sets
has at most $\aleph_1$ members. For each $U\in\mathcal B$ choose
$x_U\in U$ and let $F(U)=\{V\in\mathcal B:x_U\in V\}$.

Well-order $\mathcal B$ and retain $U$ precisely when it belongs
to no $F(V)$ for an earlier retained $V$. Give each retained $U$
one of $\aleph_1$ colours, avoiding the colours of the earlier retained
members of $F(U)$. This is possible since $F(U)$ is countable.

For two retained members $U,V$ of the same colour, with $U$ earlier
than $V$, we have $x_U\notin V$ by the retention rule and
$x_V\notin U$ by the colouring rule. Thus within a single colour
the marked points are distinct and form a discrete subspace.
Each colour class is therefore countable.

There are at most $\aleph_1$ retained members, and the corresponding
countable sets $F(U)$ cover $\mathcal B$. Applying the bound to the
nonempty members of the given base proves the claim. $\blacksquare$
