---
name: "$S_3$-decorated suspensions have covering dimension at most one"
kind: transfer
operator: s3-decorated-suspension
clauses:
  - [result.dim-at-most-one]
status: lean
lean: TopologyByExample.DecoratedSuspension.dimAtMostOneSpace
---
## Statement

Every [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) has [covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

Given a finite open cover of $S_{S_3}(X)$, retain one member containing $p$ and one member
containing $q_0$, and replace every other member by the empty set. Because an open set
containing a minimal adjoined point contains all points above it and all of $X$, the
retained pair covers $S_{S_3}(X)$ with multiplicity at most two. $\blacksquare$
