import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_1.I4_1_1
open Set Topology
namespace Engelking

universe u

/-- A sequence converges in a metric `ρ` exactly when it converges in the topology that `ρ`
induces. -/
private theorem convergesTo_iff_tendsto_metricTopology {X : Type u} {ρ : X → X → ℝ}
    (h : IsMetric ρ) (s : ℕ → X) (x : X) :
    ConvergesTo ρ s x ↔ @Filter.Tendsto ℕ X s Filter.atTop (@nhds X (metricTopology ρ) x) := by
  let _m := h.toMetricSpace
  rw [← IsMetric.toMetricSpace_topology h]
  exact convergesTo_dist_iff

/-- Engelking 4.1.2. Two metrics on a set are equivalent (induce the same topology) exactly when
they have the same convergent sequences. Sequential convergence determines closures (4.1.1), and
closures determine the topology via closed sets. -/
theorem equivalentMetrics_iff_same_convergence {X : Type u} {ρ₁ ρ₂ : X → X → ℝ}
    (h₁ : IsMetric ρ₁) (h₂ : IsMetric ρ₂) :
    EquivalentMetrics ρ₁ ρ₂ ↔
      ∀ (x : X) (s : ℕ → X), ConvergesTo ρ₁ s x ↔ ConvergesTo ρ₂ s x := by
  constructor
  · intro hE x s
    have hτ : metricTopology ρ₁ = metricTopology ρ₂ := hE
    rw [convergesTo_iff_tendsto_metricTopology h₁, convergesTo_iff_tendsto_metricTopology h₂, hτ]
  · intro h
    have hcl : ∀ A : Set X,
        @closure X (metricTopology ρ₁) A = @closure X (metricTopology ρ₂) A := by
      intro A
      ext x
      rw [mem_closure_metricTopology_iff_exists_seq ρ₁ h₁ A x,
        mem_closure_metricTopology_iff_exists_seq ρ₂ h₂ A x]
      exact exists_congr fun s => and_congr Iff.rfl (h x s)
    have hτ : metricTopology ρ₁ = metricTopology ρ₂ := by
      rw [TopologicalSpace.ext_iff_isClosed]
      intro A
      rw [← @closure_eq_iff_isClosed X (metricTopology ρ₁), ← @closure_eq_iff_isClosed X (metricTopology ρ₂),
        hcl A]
    exact hτ

end Engelking
