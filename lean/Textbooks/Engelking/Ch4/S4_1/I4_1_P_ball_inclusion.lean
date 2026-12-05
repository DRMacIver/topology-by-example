import Engelking.Glossary.Ch4

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.P.ball-inclusion. If a point `x₁` lies in the open ball `B(x₀, r)` of a metric
space, then the radius `r - ρ(x₀, x₁)` is positive. -/
theorem sub_dist_pos_of_mem_openBall {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ)
    (x₀ x₁ : X) (r : ℝ) (hr : 0 < r) (h : x₁ ∈ openBall ρ x₀ r) :
    0 < r - ρ x₀ x₁ := by
  -- The metric and radius hypotheses are not needed for this step; they are kept in the statement.
  have _ := hρ
  have _ := hr
  -- `x₁ ∈ B(x₀, r)` says exactly `ρ(x₀, x₁) < r`, so the gap `r - ρ(x₀, x₁)` is positive.
  have h' : ρ x₀ x₁ < r := h
  linarith

/-- Engelking 4.1.P.ball-inclusion. If `x₁` lies in the open ball `B(x₀, r)` of a metric space,
then the open ball about `x₁` of radius `r - ρ(x₀, x₁)` is contained in `B(x₀, r)`. -/
theorem openBall_sub_openBall_of_mem_openBall {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ)
    (x₀ x₁ : X) (r : ℝ) (hr : 0 < r) (h : x₁ ∈ openBall ρ x₀ r) :
    openBall ρ x₁ (r - ρ x₀ x₁) ⊆ openBall ρ x₀ r := by
  -- Triangle inequality through `x₁`: `ρ(x₀, x) ≤ ρ(x₀, x₁) + ρ(x₁, x) < ρ(x₀, x₁) + (r - ρ(x₀, x₁)) = r`.
  obtain ⟨⟨_, _, _, htri⟩, _⟩ := hρ
  have _ := hr
  have _ := h
  intro x hx
  have hx' : ρ x₁ x < r - ρ x₀ x₁ := hx
  have htri' : ρ x₀ x ≤ ρ x₀ x₁ + ρ x₁ x := htri x₀ x₁ x
  show ρ x₀ x < r
  linarith

end Engelking
