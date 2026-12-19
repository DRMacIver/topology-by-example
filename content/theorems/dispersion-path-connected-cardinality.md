---
name: Path connected spaces with countable dispersion and unique sequential limits have size continuum when nondegenerate
kind: implication
hypotheses: [unique-sequential-limits, has-countable-dispersion-set, path-connected, nondegenerate]
conclusion: cardinality-c
status: lean
lean: TopologyByExample.DispersionPathDensity.path_card
---
## Statement

Every [nondegenerate](../properties/nondegenerate.md)
[path connected](../properties/path-connected.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has [cardinality continuum](../properties/cardinality-c.md).

## Proof

The entire space is one nontrivial path component.
The [union of all nontrivial path components](dispersion-path-union-cardinality.md)
has cardinality at most $\mathfrak c$. A
[smaller space with unique sequential limits](unique-sequential-limits-cardinality-less-than-c-implies-totally-path-disconnected.md)
could have only constant paths. $\blacksquare$
