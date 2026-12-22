---
name: Convergence properties of decorated loose countable metric bridge bouquets
kind: transfer
operator: decorated-loose-countable-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.first-countable, result.frechet-urysohn]
  - [arg1.finite, ~result.first-countable]
status: lean
lean: TopologyByExample.MetricBridge.looseExtra_frechet
lean_proof: "⟨fun _ ↦ TopologyByExample.MetricBridge.looseExtra_frechet X, fun hfc ↦ by_contra fun hinf ↦ letI : Infinite X := not_finite_iff_infinite.mp hinf; TopologyByExample.MetricBridge.looseExtra_notFirst X hfc⟩"
---
## Statement

For a nonempty first-countable space $X$, the [decorated loose countable metric bridge bouquet](../operators/decorated-loose-countable-metric-bridge-bouquet.md) is
Fréchet–Urysohn; whenever $X$ is infinite, it fails to be first countable.

## Proof

Every point except the loose apex $p_1$ has a countable neighbourhood basis (product collars on the
first-countable spine, uniform tubes at all other shared apexes, and open copies elsewhere). At
$p_1$, any set whose trace in every copy avoids $p_1$ in its closure is separated from $p_1$ by a
star neighbourhood, so every closure point at $p_1$ is witnessed by a sequence inside a single
first-countable copy. When $X$ is infinite, a countable basis at $p_1$ would allow choosing one
non-apex point from distinct copies in each basic neighbourhood, forming a closed set accumulating
at $p_1$ unless $p_1$ had no countable basis. $\blacksquare$
