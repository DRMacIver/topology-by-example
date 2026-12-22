---
name: A continuum bound for spaces with open path components and countable dispersion
kind: implication
hypotheses: [unique-sequential-limits, has-countable-dispersion-set, open-path-components, density-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.DispersionPathDensity.open_paths_card
---
## Statement

Suppose $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [open path components](../properties/open-path-components.md)
and [density at most the continuum](../properties/density-at-most-c.md),
it has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Apply the [cardinality bound in terms of density](dispersion-open-path-density-bound.md)
with $d(X)\leq\mathfrak c$. $\blacksquare$
