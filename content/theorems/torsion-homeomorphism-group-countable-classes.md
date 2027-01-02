---
name: 'Countable indistinguishability classes for a torsion homeomorphism group'
kind: general
concerns:
  properties: [torsion-homeomorphism-group, t0]
status: lean
lean: TopologyByExample.CompactPointClosures.fibres_torsion
---
## Statement

Suppose that the [homeomorphism group](../properties/torsion-homeomorphism-group.md) is a torsion group for a space $X$.
For every $x\in X$, the set of points topologically indistinguishable
from $x$ is countable.

## Proof

Every permutation of a class of indistinguishable points extends by the
identity to a homeomorphism, since it preserves each open set.
An infinite class would admit a permutation of infinite order by
shifting a sequence indexed by $\mathbb Z$ and fixing all remaining
points. Thus each class is finite. $\blacksquare$
