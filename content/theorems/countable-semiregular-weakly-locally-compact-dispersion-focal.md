---
name: Dispersion points are focal in countable semiregular spaces with compact neighbourhoods
kind: implication
hypotheses: [countable, weakly-locally-compact, semiregular, has-dispersion-point]
conclusion: has-focal-point
status: lean
lean: TopologyByExample.focal_of_countable_semiregular_weaklyLocallyCompact_dispersion
---
## Statement

Every [countable](../properties/countable.md)
[weakly locally compact](../properties/weakly-locally-compact.md)
[semiregular](../properties/semiregular.md) space with a
[dispersion point](../properties/has-dispersion-point.md) has a
[focal point](../properties/has-focal-point.md).

## Proof

Every neighbourhood of the dispersion point contains a regular open
neighbourhood $R$ of that point. Since
[$R$ is dense](countable-weakly-locally-compact-dispersion-dense.md),
we have $R=\operatorname{int}\overline R=X$. Thus the dispersion point
is focal. $\blacksquare$
