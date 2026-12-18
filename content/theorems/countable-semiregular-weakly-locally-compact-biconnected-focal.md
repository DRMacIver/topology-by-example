---
name: Focal points in countable semiregular biconnected spaces with compact neighbourhoods
kind: implication
hypotheses: [countable, weakly-locally-compact, semiregular, biconnected]
conditions: [nonempty]
conclusion: has-focal-point
status: lean
lean: TopologyByExample.focal_of_countable_semiregular_weaklyLocallyCompact_biconnected
---
## Statement

Every nonempty [countable](../properties/countable.md)
[weakly locally compact](../properties/weakly-locally-compact.md)
[semiregular](../properties/semiregular.md)
[biconnected](../properties/biconnected.md) space has a
[focal point](../properties/has-focal-point.md).

## Proof

If there is a dispersion point then
[it is focal](countable-semiregular-weakly-locally-compact-dispersion-focal.md).
Suppose there is none.

In the $T_1$ case the
[isolated points are dense](countable-t1-semiregular-weakly-locally-compact-dense-isolated.md),
so there is an open singleton. It is also closed, hence by connectedness
is the whole space.

In the remaining case the space has a
[generic point](not-t1-biconnected-not-dispersion-implies-has-generic-point.md).
Every regular open neighbourhood of that point is dense and thus is
the whole space. Semiregularity makes the point focal. $\blacksquare$
