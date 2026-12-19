---
name: Dimension of a double away from a dispersion point
kind: transfer
operator: dispersion-double
clauses:
  - [~arg1.t1, ~arg1.has-dispersion-point, ~arg1.dim-at-most-one, arg1.subsingleton, result.dim-at-most-one]
  - [~arg1.t1, ~arg1.has-dispersion-point, ~result.dim-at-most-one, arg1.subsingleton, arg1.dim-at-most-one]
  - [~arg1.t1, ~arg1.has-dispersion-point, ~arg1.finite-dimensional, arg1.subsingleton, result.finite-dimensional]
  - [~arg1.t1, ~arg1.has-dispersion-point, ~result.finite-dimensional, arg1.subsingleton, arg1.finite-dimensional]
  - [~arg1.t1, ~arg1.has-dispersion-point, ~arg1.countable-dimensional, arg1.subsingleton, result.countable-dimensional]
  - [~arg1.t1, ~arg1.has-dispersion-point, ~result.countable-dimensional, arg1.subsingleton, arg1.countable-dimensional]
  - [~arg1.t1, ~arg1.has-dispersion-point, ~arg1.completely-normal, ~arg1.weakly-infinite-dimensional, arg1.subsingleton, result.weakly-infinite-dimensional]
  - [~arg1.t1, ~arg1.has-dispersion-point, ~arg1.completely-normal, ~result.weakly-infinite-dimensional, arg1.subsingleton, arg1.weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.DispersionDouble.dimAtMostOne_iff
lean_proof: >-
  ⟨fun hT hD h0 ↦ by
    let := hT
    let := hD
    let := h0
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.DispersionDouble.dimAtMostOne_iff hn).mpr h0),
  fun hT hD h0 ↦ by
    let := hT
    let := hD
    let := h0
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.DispersionDouble.dimAtMostOne_iff hn).mp h0),
  fun hT hD h0 ↦ by
    let := hT
    let := hD
    let := h0
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.DispersionDouble.finiteDimensional_iff hn).mpr h0),
  fun hT hD h0 ↦ by
    let := hT
    let := hD
    let := h0
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.DispersionDouble.finiteDimensional_iff hn).mp h0),
  fun hT hD h0 ↦ by
    let := hT
    let := hD
    let := h0
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.DispersionDouble.countableDimensional_iff hn).mpr h0),
  fun hT hD h0 ↦ by
    let := hT
    let := hD
    let := h0
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.DispersionDouble.countableDimensional_iff hn).mp h0),
  fun hT hD h0 h1 ↦ by
    let := hT
    let := hD
    let := h0
    let := h1
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.DispersionDouble.weaklyInfiniteDimensional_iff hn).mpr h1),
  fun hT hD h0 h1 ↦ by
    let := hT
    let := hD
    let := h0
    let := h1
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.DispersionDouble.weaklyInfiniteDimensional_iff hn).mp h1)⟩
---
## Statement

Let $X$ be a nondegenerate [$T_1$ space](../properties/t1.md) with a
[dispersion point](../properties/has-dispersion-point.md) $p$.
The [double](../operators/dispersion-double.md) has
[dimension at most one](../properties/dim-at-most-one.md) if and only
if $X$ does. The same holds for
[finite dimensionality](../properties/finite-dimensional.md) and
[countable dimensionality](../properties/countable-dimensional.md).
If $X$ is [completely normal](../properties/completely-normal.md),
it also holds for [weak infinite dimensionality](../properties/weakly-infinite-dimensional.md).

## Proof

Suppose $X$ has dimension at most $n$. Given a finite open cover
of the double, remove the gluing point $g$ from all but one member
containing it. The resulting sets are still open since $g$ is closed.
Restrict this cover to each copy and shrink the sets there to an open
cover of multiplicity at most $n+1$. Only the chosen member can cover
$g$ in either copy. Thus the two shrinkings agree at $g$, and uniting
corresponding members gives an open shrinking of the same multiplicity
bound on the double. Restriction to a closed copy gives the converse.
Countable covers by zero-dimensional subspaces can likewise be combined
or restricted.

Complete normality passes to the double. Indeed, every subspace is
covered by its two closed intersections with the copies, which are
normal. To separate two disjoint closed sets, one can extend a
continuous separating function from the first piece across the
second, prescribing the same constant values on the closed sets
and retaining the values on the overlap. The
[countable union theorem](weakly-infinite-dimensional-countable-cover.md)
now applies to the copies. Conversely weak infinite dimensionality
passes to closed subspaces.
