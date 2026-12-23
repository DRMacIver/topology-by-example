---
name: Cardinality under semiregularity, countable π-weight, finitely many orbits and a torsion homeomorphism group
kind: implication
hypotheses: [countable-pi-weight, finitely-many-orbits, semiregular, torsion-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.RegularOpenOrbitCodes.torsion
---
## Statement

Let $X$ be [semiregular](../properties/semiregular.md) with
[countable π-weight](../properties/countable-pi-weight.md) and [finitely many orbits](../properties/finitely-many-orbits.md).
If $X$ has [a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md),
then $X$ has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

In a semiregular space any two points distinguished by an open set
are distinguished by a regular open set. Taking one representative per
indistinguishability class, the [regular open count](regular-open-orbit-codes.md)
gives at most $\mathfrak c$ classes.

An infinite class admits a permutation of infinite order on a countably infinite subset. Extending it by the identity gives a homeomorphism of infinite order.
Each class is therefore countable, giving the bound. $\blacksquare$
