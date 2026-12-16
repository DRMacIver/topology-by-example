---
name: Convergence properties of decorated countable metric bridge bouquets
kind: transfer
operator: decorated-countable-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.discrete, result.frechet-urysohn]
  - [~arg1.discrete, arg1.finite, ~result.first-countable]
status: lean
lean: TopologyByExample.MetricBridge.extraFrechet
lean_proof: "⟨fun _ ↦ TopologyByExample.MetricBridge.extraFrechet X, fun _ hfc ↦ by_contra fun hinf ↦ letI : Infinite X := not_finite_iff_infinite.mp hinf; TopologyByExample.MetricBridge.extraNotFirst X hfc⟩"
---
## Statement

For a nonempty discrete space $X$, the [decorated countable metric bridge bouquet](../operators/decorated-countable-metric-bridge-bouquet.md)
is Fréchet–Urysohn; if $X$ is also infinite, it fails to be first countable.

## Proof

The model is Fréchet–Urysohn (being metrizable, or a finite closed union of two
metrizable spaces in the decorated case). When $X$ is discrete, the union of the
closures on individual copies is closed because all identifications lie among the
closed discrete ports, so the bouquet is Fréchet–Urysohn. At a shared port approached
by nonports, a countable neighbourhood basis would allow picking one nonport from
distinct copies for each basic neighbourhood, forming a closed set missing the port. $\blacksquare$
