---
name: Countability from open orbits, countable dispersion and the absence of closed points
kind: implication
hypotheses: [open-orbits, has-countable-dispersion-set, ~has-closed-point]
conclusion: countable
status: lean
lean: TopologyByExample.OrbitDispersion.countable
---
## Statement

A space with [open homeomorphism orbits](../properties/open-orbits.md),
a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and no [closed point](../properties/has-closed-point.md)
is [countable](../properties/countable.md).

## Proof

The [countable set of nonclosed points](open-orbits-dispersion-nonclosed-points.md)
is the whole space. $\blacksquare$
