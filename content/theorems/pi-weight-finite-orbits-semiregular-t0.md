---
name: Cardinality under semiregularity, countable π-weight, finitely many orbits and T₀ separation
kind: implication
hypotheses: [countable-pi-weight, finitely-many-orbits, semiregular, t0]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.RegularOpenOrbitCodes.t0
---
## Statement

Let $X$ be [semiregular](../properties/semiregular.md) with
[countable π-weight](../properties/countable-pi-weight.md) and [finitely many orbits](../properties/finitely-many-orbits.md).
If $X$ has [T₀ separation](../properties/t0.md),
then $X$ has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

In a semiregular space any two points distinguished by an open set
are distinguished by a regular open set. Taking one representative per
indistinguishability class, the [regular open count](regular-open-orbit-codes.md)
gives at most $\mathfrak c$ classes.

Distinct points are topologically distinguishable by the $T_0$ axiom. $\blacksquare$
