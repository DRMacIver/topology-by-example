---
name: 'A two-sided partition of an interval has a perfect common boundary'
kind: general
concerns:
  properties: [connected, scattered]
status: lean
lean: TopologyByExample.LuzinResolution.Midpoint.perfect_boundary
---
## Statement

Partition a closed bounded interval $J$ into two nonempty sets
$P,Q$. Assume that for each $x$ in either piece and $y\ne x$
in $J$ there is a point of the same piece as $x$ strictly
between $x$ and $y$. Then $\overline P\cap\overline Q$ is
nonempty and [perfect](../glossary/cantor-bendixson-derivative.md). In particular it cannot be contained
in a set satisfying the [Luzin condition](luzin-resolution-sites.md).

## Proof

The two closures meet by connectedness, and their intersection is
closed. Let $x$ be in both closures. Then $x\in J$, since $J$ is
closed. Say $x\in P$. In an arbitrarily small interval about
$x$ choose $y\in Q$, then $w\in P$ strictly between $x$ and $y$.
The closed interval from $w$ to $y$ is covered by $\overline P$
and $\overline Q$ and meets both, so contains a common point.
This point differs from $x$. The argument for $x\in Q$ interchanges
the two sets. Thus the common boundary has no isolated point.

A nonempty perfect subset of the line contains a copy of the
Cantor set. This copy is closed, uncountable and nowhere dense,
so cannot lie in a set satisfying the Luzin condition.
$\blacksquare$
