---
name: The union of the nontrivial path components has size at most the continuum
kind: general
concerns: {properties: [has-countable-dispersion-set, unique-sequential-limits, cardinality-at-most-c, totally-path-disconnected]}
status: lean
lean: TopologyByExample.DispersionPathDensity.union_card
---
## Statement

Suppose $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
The union of all path components with at least two points has
cardinality at most $\mathfrak c$.

## Proof

Fix a countable dispersion set $D$. Since $X$ is
[$T_1$](unique-sequential-limits-implies-t1.md), each point in the union
is the [limit of a sequence in $D$](dispersion-path-sequential-density.md).
Choose one such sequence for each point. Distinct points give distinct
sequences by uniqueness of limits, and there are at most
$\aleph_0^{\aleph_0}=\mathfrak c$ sequences to choose from. $\blacksquare$
