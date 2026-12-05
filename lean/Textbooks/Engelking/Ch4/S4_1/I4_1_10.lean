import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_1.I4_1_9

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.10. Let `ρ` be a metric on `X`, with the topology it induces. For every set
`A ⊆ X`, the map `x ↦ ρ(x, A)` (the distance from `x` to `A`, in the glossary's convention) is
continuous from `X` to `ℝ`. -/
theorem continuous_distPtSet_of_isMetric {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ)
    (A : Set X) :
    @Continuous X ℝ (metricTopology ρ) _ (fun x => distPtSet ρ x A) := by
  -- The distance to `A` is 1-Lipschitz (4.1.9): `|f x - f y| ≤ ρ x y`. So for an open `V ⊆ ℝ`
  -- and a point `x` with `f x ∈ V`, a ball of radius `ε` about `f x` inside `V` pulls back to a
  -- `ρ`-ball of radius `ε` about `x`.
  refine continuous_def.2 fun V hV => ?_
  refine isOpen_metricTopology_iff.2 ?_
  intro x hx
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV (distPtSet ρ x A) hx
  refine ⟨ε, hε, fun y hy => ?_⟩
  show distPtSet ρ y A ∈ V
  refine hball (Metric.mem_ball.2 ?_)
  show dist (distPtSet ρ y A) (distPtSet ρ x A) < ε
  rw [Real.dist_eq, abs_sub_comm]
  exact lt_of_le_of_lt (abs_distPtSet_sub_distPtSet_le_of_isMetric ρ hρ x y A) hy

end Engelking
