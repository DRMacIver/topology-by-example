---
name: 'Countable indistinguishability classes for an abelian homeomorphism group'
kind: general
concerns:
  properties: [abelian-homeomorphism-group, t0]
status: lean
lean: TopologyByExample.CompactPointClosures.fibres_abelian
---
## Statement

Let $X$ be a space whose [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md).
For every $x\in X$, the set of points topologically indistinguishable
from $x$ is countable.

## Proof

Every permutation of a class of indistinguishable points extends by the
identity to a homeomorphism, since it preserves each open set.
Three distinct points in one class would therefore yield two
noncommuting transpositions. Each class has at most two points. $\blacksquare$
