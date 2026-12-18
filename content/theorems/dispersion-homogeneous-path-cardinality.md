---
name: Cardinality of homogeneous spaces with countable dispersion and a nonconstant path
kind: implication
hypotheses: [unique-sequential-limits, has-countable-dispersion-set, homogeneous, ~totally-path-disconnected]
conclusion: cardinality-c
status: lean
lean: TopologyByExample.DispersionPathDensity.homogeneous_card
---
## Statement

Let $X$ be [homogeneous](../properties/homogeneous.md) with
[unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ admits a [nonconstant path](../properties/totally-path-disconnected.md),
then it has [cardinality continuum](../properties/cardinality-c.md).

## Proof

By homogeneity a homeomorphism can carry a point of the nonconstant path
to any given point, so every path component is nontrivial.
The [union of all nontrivial path components](dispersion-path-union-cardinality.md)
has cardinality at most $\mathfrak c$. A
[smaller space with unique sequential limits](unique-sequential-limits-cardinality-less-than-c-implies-totally-path-disconnected.md)
could have only constant paths. $\blacksquare$
