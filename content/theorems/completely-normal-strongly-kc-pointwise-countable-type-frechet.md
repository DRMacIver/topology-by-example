---
name: Completely normal strongly KC spaces of pointwise countable type are Fréchet–Urysohn
kind: implication
hypotheses: [completely-normal, strongly-kc, pointwise-countable-type]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.frechet_of_stronglyKC_type
lean_proof: "@TopologyByExample.Alpha.frechet_of_stronglyKC_type X t h1 h2 h3"
---
## Statement

Every [completely normal](../properties/completely-normal.md),
[strongly KC](../properties/strongly-kc.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Singletons are countably compact, hence closed. Complete normality
therefore gives Hausdorff separation, so pointwise countable type
[gives the $k_1$ condition](t2-pointwise-countable-type-implies-k1-space.md).

Every compact subspace is completely normal and strongly KC. Indeed,
a countably compact subset of the subspace is countably compact in
the whole space and therefore closed. Thus each compact subspace
is [Fréchet–Urysohn](completely-normal-strongly-kc-countably-compact-implies-frechet.md).
Apply the [compact test for Fréchet selection](pointwise-countable-type-compact-frechet-test.md).
$\blacksquare$
