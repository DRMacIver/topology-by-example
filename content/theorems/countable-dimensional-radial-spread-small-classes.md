---
name: A continuum bound for countable-dimensional radial spaces of countable spread
kind: general
concerns:
  properties: [countable-dimensional, countable-spread, radial, cardinality-at-most-c]
status: lean
lean: TopologyByExample.RadialSpread.cardinality
---
## Statement

Let $X$ be a [countable-dimensional](../properties/countable-dimensional.md)
[radial](../properties/radial.md) space of
[countable spread](../properties/countable-spread.md).
If every class of topologically indistinguishable points is countable,
then $X$ has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Choose one representative of each class in each zero-dimensional
piece. As in the [Fréchet–Urysohn case](countable-dimensional-frechet-spread-small-classes.md),
it suffices to show that the Hausdorff subspace of representatives
in each piece is Fréchet–Urysohn.

Each such subspace inherits countable spread and radiality. Indeed,
a transfinite sequence in a subset converging to a point of the
subspace also converges there in the subspace topology.
Radial spaces are pseudoradial, so the
[tightness bound](pseudoradial-spread-r1-tightness.md) applies.
In a radial space [countable tightness implies the Fréchet–Urysohn property](radial-countable-tightness-implies-frechet-urysohn.md),
as required. $\blacksquare$
