---
name: 'Fréchet selection from $\alpha_3$ when all discrete subspaces are finite'
kind: implication
hypotheses: [no-infinite-discrete-subspace, countable-tightness, alpha-3]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.Joint.frechet_of_no_infinite_discrete
lean_proof: "@TopologyByExample.Alpha.Joint.frechet_of_no_infinite_discrete X t h1 h2 h3"
---
## Statement

Every [$\alpha_3$](../properties/alpha-3.md) space of
[countable tightness](../properties/countable-tightness.md)
with [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

The countable power [inherits $\alpha_3$](countable-power-alpha-3.md),
so [has $\alpha_4$](alpha-3-implies-alpha-4.md).
Apply the [countable power test](countable-power-alpha-4-noetherian-frechet.md).
$\blacksquare$

## Sharpness

The [ordinal rows with labelled closed blocks](../spaces/ordinal-labelled-rows/index.md)
are [Noetherian](../spaces/ordinal-labelled-rows/noetherian.md),
so all discrete subspaces are finite. They have
[a countable network](../spaces/ordinal-labelled-rows/countable-network.md)
and hence countable tightness. They satisfy
[$\alpha_4$](../spaces/ordinal-labelled-rows/alpha-4.md)
but are [nonsequential](../spaces/ordinal-labelled-rows/sequential.md).
