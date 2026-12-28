---
name: A closed discrete set bound from a small diagonal
kind: general
concerns:
  properties: [strongly-star-compact, small-diagonal, countable-extent, closed-discrete-continuum]
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.strict_bound_smallDiagonal
---
## Statement

Let $X$ be [strongly star-compact](../properties/strongly-star-compact.md)
with a [small diagonal](../properties/small-diagonal.md).
Every uncountable closed discrete set $D\subseteq X$ has $|D|<|X|$.

## Proof

Delete from $D$ the [countably many points](small-diagonal-support.md)
in nontrivial specialisations. The rest is still closed and discrete
and has the same cardinality as $D$. None of its points lies in
the closure of any other singleton, so the
[closed discrete set bound](strongly-star-compact-closed-discrete-bound.md)
applies. $\blacksquare$
