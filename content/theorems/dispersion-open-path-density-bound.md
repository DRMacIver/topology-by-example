---
name: Bounding cardinality by density in spaces with open path components and countable dispersion
kind: general
concerns: {properties: [has-countable-dispersion-set, unique-sequential-limits, open-path-components, density-at-most-c, cardinality-at-most-c]}
status: lean
lean: TopologyByExample.DispersionPathDensity.density_card
---
## Statement

If $X$ has [unique sequential limits](../properties/unique-sequential-limits.md),
a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and [open path components](../properties/open-path-components.md), then
$$
|X|\leq \max\{\mathfrak c,d(X)\},
$$
where $d(X)$ is the density of $X$.

## Proof

Choose a dense subset of cardinality at most $d(X)$. Every singleton
path component is open, so its point belongs to the dense subset.
The [union of the other path components](dispersion-path-union-cardinality.md)
has size at most $\mathfrak c$. Adding these bounds gives the result.
$\blacksquare$
