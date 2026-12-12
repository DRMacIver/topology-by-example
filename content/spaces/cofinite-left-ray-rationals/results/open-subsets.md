---
name: Nonempty open subsets are noncompact
status: lean
lean: TopologyByExample.CofiniteLeftRayRat.not_isCompact_of_open
order: 2
---
## Statement

No nonempty open set is compact.

## Proof

Given a point $x$ of an open set $U$, take $B(a,F)$ with $x\in B(a,F)\subseteq U$.
There are infinitely many rationals strictly between $x$ and $a$, so one of
them lies outside $F$. Thus $U$ has no greatest element and is
[not compact](compact-subsets.md). $\blacksquare$
