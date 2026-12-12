---
name: Dimension obstructions from paths in a Hausdorff space
kind: transfer
operator: countable-power
clauses:
  - [~arg1.t2, ~result.finite-dimensional, arg1.totally-path-disconnected]
  - [~arg1.t2, ~result.countable-dimensional, arg1.totally-path-disconnected]
  - [~arg1.t2, ~result.weakly-infinite-dimensional, arg1.totally-path-disconnected]
status: lean
lean: TopologyByExample.countablePower_dimensions_of_not_totallyPathDisconnected
lean_proof: >-
  ⟨fun _ h ↦ Classical.byContradiction fun hn ↦
  (TopologyByExample.countablePower_dimensions_of_not_totallyPathDisconnected hn).1 h,
  fun _ h ↦ Classical.byContradiction fun hn ↦
  (TopologyByExample.countablePower_dimensions_of_not_totallyPathDisconnected hn).2.1 h,
  fun _ h ↦ Classical.byContradiction fun hn ↦
  (TopologyByExample.countablePower_dimensions_of_not_totallyPathDisconnected hn).2.2 h⟩
---
## Statement

If the space $X$ is [Hausdorff](../properties/t2.md) and its
[countable power](../operators/countable-power.md) is
[finite-dimensional](../properties/finite-dimensional.md),
[countable-dimensional](../properties/countable-dimensional.md) or
[weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md),
then $X$ is [totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

A path between distinct points in a Hausdorff space contains an injective
path joining them. Its image is a closed copy of $[0,1]$ by compactness.
Taking its countable power gives a closed copy of the
[Hilbert cube](../spaces/hilbert-cube/index.md) in $X^{\mathbb N}$.

All three properties pass to closed subspaces. The Hilbert cube is
[not weakly infinite-dimensional](../spaces/hilbert-cube/weakly-infinite-dimensional.md).
It is normal, so it cannot be
[finite-dimensional](normal-finite-dimensional-implies-weakly-infinite-dimensional.md).
It is also second countable and completely normal, so it cannot be
[countable-dimensional](countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional.md).
$\blacksquare$
