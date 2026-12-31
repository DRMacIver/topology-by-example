---
name: 'Relatively compact sets from a weak base at infinity'
kind: general
concerns:
  properties: [weakly-first-countable, lindelof, compact, sigma-relatively-compact]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.OnePointTests.relative_stages
---
## Statement

Suppose $X$ is [Lindelöf](../properties/lindelof.md) and its
[one-point compactification](../operators/one-point-compactification.md)
is [weakly first countable](../properties/weakly-first-countable.md).
There are relatively compact sets $D_n\subseteq X$ for $n\in\mathbb N$
such that every set with [compact](../properties/compact.md) closure
lies in some $D_n$. Here a set is relatively compact if every open
cover of $X$ has a finite subfamily covering that set.

In particular $X$ is [$\sigma$-relatively compact](../properties/sigma-relatively-compact.md)
if every singleton closure meets a fixed countable set or contains
a point whose singleton closure is compact.

## Proof

Take the [sets controlling compact-finite subsets](one-point-weak-compact-finite-stages.md).
If an open cover has no finite subfamily covering $D_n$, take a
countable subcover $(U_i)$ and choose $x_j\in D_n\setminus\bigcup_{i\le j}U_i$.
Each compact subset of $X$ lies in a finite initial union of the $U_i$
and so contains $x_j$ for only finitely many $j$. This gives an infinite
compact-finite subset of $D_n$, a contradiction.

For the last assertion add the points of the fixed countable set to
the $D_n$, at most one per set, preserving relative compactness.
Then replace each set by the intersection of its open supersets.
A finite family of open sets covering the original set still covers
the enlarged set. If $p\in\overline{\{x\}}$ belongs to one of the
sets before enlargement, then $x$ belongs to it afterwards.
By hypothesis this accounts for every $x$. $\blacksquare$
