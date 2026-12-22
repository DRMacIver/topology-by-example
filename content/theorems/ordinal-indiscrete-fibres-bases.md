---
name: Bases of ordinals with indiscrete fibres
kind: general
concerns: {properties: [artinian, hereditarily-connected, finitely-many-open-sets, second-countable, weight-at-most-c]}
status: lean
lean: TopologyByExample.OrdinalFibres.bases
---
## Statement

Let $X$ be an [ordinal with nonempty indiscrete fibres](ordinal-indiscrete-fibres.md)
$F_\xi$ for $\xi<\alpha$. Then $X$ has
[finitely many open sets](../properties/finitely-many-open-sets.md) exactly
when $\alpha$ is finite. It is [second countable](../properties/second-countable.md)
exactly when $\alpha$ is countable, and has
[weight at most $\mathfrak c$](../properties/weight-at-most-c.md) exactly
when $|\alpha|\leq\mathfrak c$.

## Proof

The sets $\bigcup_{\eta\leq\xi}F_\eta$ for $\xi<\alpha$ are pairwise
distinct. They form a base because each is the least open neighbourhood
of any point in its last fibre. Each must belong to every base, since a
basic neighbourhood of such a point contained in its least neighbourhood
equals that neighbourhood. Thus the smallest size of a base is
$|\alpha|$. The topology is finite precisely when it has a finite base,
since every open set is a union of basic open sets. $\blacksquare$
