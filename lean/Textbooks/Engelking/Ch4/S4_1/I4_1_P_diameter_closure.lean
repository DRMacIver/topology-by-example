import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking
universe u

/-- Engelking 4.1.P.diameter-closure. In a metric space, a set and its closure (taken in the
topology induced by the metric) have the same diameter. -/
theorem diam_closure_eq {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) (A : Set X) :
    diam ρ A = diam ρ (@closure X (metricTopology ρ) A) := by
  -- The metric `ρ` gives a Mathlib metric space `m` whose topology is `metricTopology ρ`,
  -- and whose distance is `ρ`. Under these identifications the statement is Mathlib's
  -- `Metric.ediam_closure`.
  let m : MetricSpace X := hρ.toMetricSpace
  have htop : m.toUniformSpace.toTopologicalSpace = metricTopology ρ := hρ.toMetricSpace_topology
  have hd : ∀ B : Set X, diam ρ B = Metric.ediam B := fun B => diam_dist B
  rw [hd, hd, ← htop]
  exact (Metric.ediam_closure A).symm

end Engelking
