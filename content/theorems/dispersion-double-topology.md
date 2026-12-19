---
name: Separability and metrizability of a double away from a dispersion point
kind: transfer
operator: dispersion-double
clauses:
  - [~arg1.t1, ~arg1.has-dispersion-point, ~arg1.separable, arg1.subsingleton, result.separable]
  - [~arg1.t1, ~arg1.has-dispersion-point, ~arg1.completely-metrizable, arg1.subsingleton, result.completely-metrizable]
  - [~arg1.t1, ~arg1.has-dispersion-point, ~arg1.nowhere-locally-compact, arg1.subsingleton, result.nowhere-locally-compact]
status: lean
lean: TopologyByExample.DispersionDouble.separable
lean_proof: >-
  ⟨fun hT hD h0 ↦ by
    let := hT
    let := hD
    let := h0
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.DispersionDouble.separable hn),
  fun hT hD h0 ↦ by
    let := hT
    let := hD
    let := h0
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.DispersionDouble.completelyMetrizable hn),
  fun hT hD h0 ↦ by
    let := hT
    let := hD
    let := h0
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.DispersionDouble.nowhereLocallyCompact hn)⟩
---
## Statement

Let $X$ be a nondegenerate [$T_1$ space](../properties/t1.md) with a
[dispersion point](../properties/has-dispersion-point.md) $p$.
Its [double](../operators/dispersion-double.md) inherits
[separability](../properties/separable.md),
[complete metrizability](../properties/completely-metrizable.md)
and [nowhere local compactness](../properties/nowhere-locally-compact.md)
from $X$.

## Proof

The union of countable dense sets in the two copies is dense.
For a compatible complete metric on $X$, retain its distances within
each copy and measure distances between copies by adding the distances
to the gluing point $g$. The triangle inequality follows from that on
each copy. Balls at $g$ are unions of balls in the copies, and each
other point has small balls lying in its own copy. This gives the
quotient topology. A Cauchy sequence has a subsequence in one of the
copies and hence converges.

A compact neighbourhood of a point would restrict to a compact
neighbourhood in any copy containing the point, since the copies
are closed.
