---
name: 'Compact neighbourhoods from countable fan tightness at infinity'
kind: general
concerns:
  properties: [compact, countable-fan-tightness, pointwise-countable-type, weakly-locally-compact]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.OnePointTests.compact_neighbourhood_of_fan
---
## Statement

Suppose every [compact](../properties/compact.md) subset of $X$ has
compact closure. If the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ has [countable fan tightness](../properties/countable-fan-tightness.md),
then every compact subset of $X$ with a countable outer base has a
compact neighbourhood. Here a countable outer base of $K$ is a sequence
of open sets containing $K$ such that each open set containing $K$
contains one of them.

## Proof

Let $B_n$ be a decreasing outer base at a compact set $K$.
Suppose $K$ has no compact neighbourhood. Then every $B_n$ accumulates
at $\infty$, since otherwise it would lie in a closed compact subset
of $X$. Pick finite sets $F_n\subseteq B_n$ whose union still has
$\infty$ in its closure.

Yet $K\cup\bigcup_n F_n$ is compact. Given an open cover, take
finitely many members covering $K$. Their union contains some $B_m$,
hence contains every $F_n$ for $n\ge m$. Only finitely many points
remain. By hypothesis the closure in $X$ of this compact set is
compact. Its complement in $X^*$ is a neighbourhood of $\infty$
missing every $F_n$, a contradiction. $\blacksquare$

In particular, if $X$ is also of
[pointwise countable type](../properties/pointwise-countable-type.md)
then it is [weakly locally compact](../properties/weakly-locally-compact.md).
