---
name: Thinning an uncountable family in the absence of Luzin sets
kind: general
axioms: [~exists-luzin-set]
concerns:
  properties: [polish, has-isolated-point]
status: lean
lean: TopologyByExample.SetTheory.uncountable_nowhere_dense
---
## Statement

Assume [there is no Luzin set](../axioms/exists-luzin-set.md).
Let $(x_i)_{i\in A}$ be an uncountable family of points of a
[Polish](../properties/polish.md) space with
[no isolated points](../properties/has-isolated-point.md).
Some closed nowhere dense set contains $x_i$ for uncountably
many indices $i$.

## Proof

If the range is countable, some point occurs uncountably often.
Its singleton is closed and nowhere dense. Otherwise the range is
uncountable and [cannot be a Luzin set](luzin-sets-crowded-polish.md).
It therefore meets some meagre set in uncountably many points.
Cover that set by countably many closed nowhere dense sets.
One of them meets the range in uncountably many points.
$\blacksquare$
