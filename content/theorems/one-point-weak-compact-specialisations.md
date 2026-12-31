---
name: 'Countability of compact-finite sets from compact specialisations'
kind: general
concerns:
  properties: [weakly-first-countable, compact]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.OnePointTests.countable_of_compact_specialisations
---
## Statement

Suppose $X$ has a [weakly first countable](../properties/weakly-first-countable.md)
[one-point compactification](../operators/one-point-compactification.md).
Suppose every singleton closure contains a point whose singleton
closure is [compact](../properties/compact.md). Then every subset
of $X$ meeting each compact subset in finitely many points is countable.

## Proof

Let $B$ be such a subset and choose $p(x)\in\overline{\{x\}}$ with
$\overline{\{p(x)\}}$ compact for each $x\in B$.
For every compact $K$, all $x\in B$ with $p(x)\in K$ belong to the
saturation of $K$, which is [compact](one-point-weak-compact-finite-stages.md).
Thus $p[B]$ also meets each compact subset in only finitely many
points and the fibres of $p$ on $B$ are finite.

Use the [same countable family of sets](one-point-weak-compact-finite-stages.md).
Each $p(x)$ belongs to some $D_n$, since the singleton has compact
closure. Each $D_n$ meets $p[B]$ finitely. Thus $p[B]$ and hence
$B$ are countable. $\blacksquare$
