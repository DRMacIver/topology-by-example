import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.P.equivalence-is-relation. Equivalence of metrics is reflexive on metrics:
every metric is equivalent to itself. -/
theorem equivalentMetrics_refl_of_isMetric {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ) :
    EquivalentMetrics ρ ρ := by
  -- Equivalence means equality of the induced topologies, which is reflexive;
  -- the metric hypothesis is not needed for this.
  have _ := hρ
  exact rfl

/-- Engelking 4.1.P.equivalence-is-relation. Equivalence of metrics is symmetric on metrics:
if `ρ₁` is equivalent to `ρ₂`, then `ρ₂` is equivalent to `ρ₁`. -/
theorem equivalentMetrics_symm_of_isMetric {X : Type u} (ρ₁ ρ₂ : X → X → ℝ)
    (h₁ : IsMetric ρ₁) (h₂ : IsMetric ρ₂) (h : EquivalentMetrics ρ₁ ρ₂) :
    EquivalentMetrics ρ₂ ρ₁ := by
  -- Equality of the induced topologies is symmetric; metric hypotheses are not needed.
  have _ := h₁
  have _ := h₂
  exact h.symm

/-- Engelking 4.1.P.equivalence-is-relation. Equivalence of metrics is transitive on metrics:
if `ρ₁` is equivalent to `ρ₂` and `ρ₂` is equivalent to `ρ₃`, then `ρ₁` is equivalent to `ρ₃`. -/
theorem equivalentMetrics_trans_of_isMetric {X : Type u} (ρ₁ ρ₂ ρ₃ : X → X → ℝ)
    (h₁ : IsMetric ρ₁) (h₂ : IsMetric ρ₂) (h₃ : IsMetric ρ₃)
    (h12 : EquivalentMetrics ρ₁ ρ₂) (h23 : EquivalentMetrics ρ₂ ρ₃) :
    EquivalentMetrics ρ₁ ρ₃ := by
  -- Equality of the induced topologies is transitive; metric hypotheses are not needed.
  have _ := h₁
  have _ := h₂
  have _ := h₃
  exact h12.trans h23

end Engelking
