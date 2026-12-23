---
name: Cardinality under semiregularity, countable π-weight, finitely many orbits and a countable dispersion set
kind: implication
hypotheses: [countable-pi-weight, finitely-many-orbits, semiregular, has-countable-dispersion-set]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.RegularOpenOrbitCodes.dispersion
---
## Statement

Let $X$ be [semiregular](../properties/semiregular.md) with
[countable π-weight](../properties/countable-pi-weight.md) and [finitely many orbits](../properties/finitely-many-orbits.md).
If $X$ has [a countable dispersion set](../properties/has-countable-dispersion-set.md),
then $X$ has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

In a semiregular space any two points distinguished by an open set
are distinguished by a regular open set. Taking one representative per
indistinguishability class, the [regular open count](regular-open-orbit-codes.md)
gives at most $\mathfrak c$ classes.

Outside the dispersion set, each class has at most one point. Indeed, two indistinguishable points form a connected pair.
Each class is therefore countable, giving the bound. $\blacksquare$
