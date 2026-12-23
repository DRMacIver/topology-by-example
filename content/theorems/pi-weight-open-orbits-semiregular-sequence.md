---
name: Cardinality under semiregularity, countable π-weight, open orbits and no nontrivial convergent sequence
kind: implication
hypotheses: [countable-pi-weight, open-orbits, semiregular, ~has-nontrivial-convergent-sequence]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.RegularOpenOrbitCodes.sequence_open
---
## Statement

Let $X$ be [semiregular](../properties/semiregular.md) with
[countable π-weight](../properties/countable-pi-weight.md) and [open orbits](../properties/open-orbits.md).
If $X$ has [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md),
then $X$ has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

In a semiregular space any two points distinguished by an open set
are distinguished by a regular open set. Taking one representative per
indistinguishability class, the [regular open count](regular-open-orbit-codes.md)
gives at most $\mathfrak c$ classes.

An infinite class contains an injective sequence converging to each of its points. Hence each class is finite.
Each class is therefore countable, giving the bound. $\blacksquare$
