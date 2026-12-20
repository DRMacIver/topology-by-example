---
name: Topology of a dispersion cycle
kind: transfer
operator: dispersion-cycle
clauses:
  - [~arg1.completely-metrizable, ~arg1.has-dispersion-point, arg1.subsingleton, result.completely-metrizable]
  - [~arg1.completely-metrizable, ~arg1.has-dispersion-point, ~arg1.separable, arg1.subsingleton, result.separable]
  - [~arg1.completely-metrizable, ~arg1.has-dispersion-point, ~arg1.nowhere-locally-compact, arg1.subsingleton, result.nowhere-locally-compact]
status: lean
lean: TopologyByExample.DispersionCycle.completelyMetrizable
lean_proof: >-
  ⟨fun hc hd ↦ by
    let := hc
    let := hd
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.DispersionCycle.completelyMetrizable hn),
  fun hc hd h0 ↦ by
    let := hc
    let := hd
    let := h0
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.DispersionCycle.separable hn),
  fun hc hd h0 ↦ by
    let := hc
    let := hd
    let := h0
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.DispersionCycle.nowhereLocallyCompact hn)⟩
---
## Statement

For a nondegenerate [completely metrizable](../properties/completely-metrizable.md)
space $X$ with a [dispersion point](../properties/has-dispersion-point.md),
the [dispersion cycle](../operators/dispersion-cycle.md) is completely
metrizable. It inherits [separability](../properties/separable.md) and
[nowhere local compactness](../properties/nowhere-locally-compact.md) from $X$.

## Proof

Choose a complete metric $d$ on $X$. Retain $d$ on each copy in the
two-copy cycle. Between $L(x)$ and $R(y)$ take the smaller of
$$d(x,a)+d(y,b),\qquad d(x,b)+d(y,a).$$
These are the lengths of the two routes through the junctions.
Switching copies twice cannot shorten a distance within one copy,
since the distance between the sites is the same on both sides.
Thus we have a metric after the two identifications. Both copies are
complete and hence closed. Every Cauchy sequence has a subsequence
in a single copy and therefore converges. Attach the third complete
copy at one point with distances across the two pieces measured
through the common point. The same completeness argument applies.

A finite closed cover determines the topology by the closed sets
on each piece, so these metrics give the quotient topology.
The union of three countable dense sets is dense. A compact
neighbourhood would intersect any closed copy through its centre
in a compact neighbourhood there.
