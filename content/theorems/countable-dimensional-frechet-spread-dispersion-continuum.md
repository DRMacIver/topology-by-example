---
name: Continuum bound for countable-dimensional Fréchet–Urysohn spaces of countable spread with a countable dispersion set
kind: implication
hypotheses: [countable-dimensional, countable-spread, frechet-urysohn, has-countable-dispersion-set]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SpreadDimension.frechet_dispersion
lean_proof: "@TopologyByExample.SpreadDimension.frechet_dispersion X t h1 h2 h3 h4"
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space of
[countable spread](../properties/countable-spread.md) with
[a countable dispersion set](../properties/has-countable-dispersion-set.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Two indistinguishable points form a connected subspace.
Each class therefore has at most one point outside the countable
dispersion set and is countable.
Apply the [bound for countable classes](countable-dimensional-frechet-spread-small-classes.md).
$\blacksquare$
