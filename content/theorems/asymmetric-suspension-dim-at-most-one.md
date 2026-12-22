---
name: "Asymmetric suspensions have covering dimension at most one"
kind: transfer
operator: asymmetric-suspension
clauses:
  - [result.dim-at-most-one]
status: lean
lean: TopologyByExample.DecoratedSuspension.dimAtMostOneSpace
---
## Statement

Every [asymmetric suspension](../operators/asymmetric-suspension.md) has [covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

Given a finite open cover of $S_{\mathrm{asym}}(X)$, retain one member containing $p$ and one member
containing $q_0$, and replace every other member by the empty set. Because an open set
containing a minimal adjoined point contains all points above it and all of $X$, the
retained pair covers $S_{\mathrm{asym}}(X)$ with multiplicity at most two. $\blacksquare$
