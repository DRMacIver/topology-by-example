import Engelking.Glossary.Ch4
import Engelking.Ch1.S1_6.I1_6_14
import Engelking.Ch4.S4_1.I4_1_1

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.P.convergence-matches-topological-limit. For a metric `ρ` on `X`, a sequence
converges to `p` in the metric sense exactly when `p` is a limit of the sequence in the topology
induced by `ρ`. -/
theorem convergesTo_iff_tendsto_metricTopology {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    (s : ℕ → X) (p : X) :
    ConvergesTo ρ s p ↔ Filter.Tendsto s Filter.atTop (@nhds X (metricTopology ρ) p) := by
  -- Pass to the Mathlib metric space carrying `ρ` as its distance; its topology is `metricTopology ρ`.
  rw [← IsMetric.toMetricSpace_topology hρ]
  exact @convergesTo_dist_iff X hρ.toMetricSpace.toPseudoMetricSpace s p

end Engelking
