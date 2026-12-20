---
name: Isolated points determine density in locally connected spaces with countable dispersion
kind: general
concerns:
  properties: [locally-connected, has-countable-dispersion-set, has-isolated-point, density-at-most-c, separable]
status: lean
lean: TopologyByExample.DispersionIsolated.density_eq
---
## Statement

Let $X$ be [locally connected](../properties/locally-connected.md) with
a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Write $I$ for the set of [isolated points](../properties/has-isolated-point.md).
The *density* $d(X)$ is the least infinite cardinal bounding the size of
some dense subset of $X$. Then
$$
d(X)=\max\{\aleph_0,|I|\}.
$$

## Proof

Every dense set contains $I$ because it meets every open singleton.
Conversely, for any countable dispersion set $D$ the set
[$D\cup I$ is dense](locally-connected-dispersion-isolated-dense-union.md).
Its size is at most $\max\{\aleph_0,|I|\}$. $\blacksquare$
