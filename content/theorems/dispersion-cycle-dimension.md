---
name: Dimension of a dispersion cycle
kind: transfer
operator: dispersion-cycle
clauses:
  - [~arg1.completely-metrizable, ~arg1.has-dispersion-point, ~arg1.dim-at-most-one, arg1.subsingleton, result.dim-at-most-one]
  - [~arg1.completely-metrizable, ~arg1.has-dispersion-point, ~result.dim-at-most-one, arg1.subsingleton, arg1.dim-at-most-one]
  - [~arg1.completely-metrizable, ~arg1.has-dispersion-point, ~arg1.finite-dimensional, arg1.subsingleton, result.finite-dimensional]
  - [~arg1.completely-metrizable, ~arg1.has-dispersion-point, ~result.finite-dimensional, arg1.subsingleton, arg1.finite-dimensional]
  - [~arg1.completely-metrizable, ~arg1.has-dispersion-point, ~arg1.countable-dimensional, arg1.subsingleton, result.countable-dimensional]
  - [~arg1.completely-metrizable, ~arg1.has-dispersion-point, ~result.countable-dimensional, arg1.subsingleton, arg1.countable-dimensional]
  - [~arg1.completely-metrizable, ~arg1.has-dispersion-point, ~arg1.weakly-infinite-dimensional, arg1.subsingleton, result.weakly-infinite-dimensional]
  - [~arg1.completely-metrizable, ~arg1.has-dispersion-point, ~result.weakly-infinite-dimensional, arg1.subsingleton, arg1.weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.DispersionCycle.dimAtMostOne_iff
lean_proof: >-
  ⟨fun hc hd h0 ↦ by
    let := hc
    let := hd
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.DispersionCycle.dimAtMostOne_iff hn).mpr h0),
  fun hc hd h0 ↦ by
    let := hc
    let := hd
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.DispersionCycle.dimAtMostOne_iff hn).mp h0),
  fun hc hd h0 ↦ by
    let := hc
    let := hd
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.DispersionCycle.finiteDimensional_iff hn).mpr h0),
  fun hc hd h0 ↦ by
    let := hc
    let := hd
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.DispersionCycle.finiteDimensional_iff hn).mp h0),
  fun hc hd h0 ↦ by
    let := hc
    let := hd
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.DispersionCycle.countableDimensional_iff hn).mpr h0),
  fun hc hd h0 ↦ by
    let := hc
    let := hd
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.DispersionCycle.countableDimensional_iff hn).mp h0),
  fun hc hd h0 ↦ by
    let := hc
    let := hd
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.DispersionCycle.weaklyInfiniteDimensional_iff hn).mpr h0),
  fun hc hd h0 ↦ by
    let := hc
    let := hd
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.DispersionCycle.weaklyInfiniteDimensional_iff hn).mp h0)⟩
---
## Statement

Let $X$ be a nondegenerate completely metrizable space with a
[dispersion point](../properties/has-dispersion-point.md).
The [dispersion cycle](../operators/dispersion-cycle.md) satisfies
each of the following conditions exactly when $X$ does.

* [Dimension at most one](../properties/dim-at-most-one.md).
* [Finite dimensionality](../properties/finite-dimensional.md).
* [Countable dimensionality](../properties/countable-dimensional.md).
* [Weak infinite dimensionality](../properties/weakly-infinite-dimensional.md).

## Proof

The three closed copies of $X$ cover the cycle. The closed sum
theorem for covering dimension gives the first two equivalences,
since the same upper bound works on every copy. For countable
dimensionality take the union of three countable decompositions
into zero-dimensional subspaces. For weak infinite dimensionality
apply the closed union theorem in the completely metrizable cycle.
Conversely all four properties pass to a closed copy.
