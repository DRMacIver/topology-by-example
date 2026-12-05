import Engelking.Glossary.Ch4

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.P.isometry-uniformly-continuous-injective, first claim. An isometry between
metric spaces is uniformly continuous with respect to the two metrics. -/
theorem uniformlyContinuousWrt_of_isIsometryWrt {X Y : Type u}
    (ρ : X → X → ℝ) (σ : Y → Y → ℝ) (hρ : IsMetric ρ) (hσ : IsMetric σ) (f : X → Y)
    (hf : IsIsometryWrt ρ σ f) :
    UniformlyContinuousWrt ρ σ f := by
  -- The metric axioms are not needed here; the `have _` lines only mark them as used.
  have _ := hρ
  have _ := hσ
  -- Given `ε > 0`, the choice `δ = ε` works: an isometry preserves distances exactly.
  intro ε hε
  refine ⟨ε, hε, fun x x' h => ?_⟩
  rw [hf x x']
  exact h

/-- Engelking 4.1.P.isometry-uniformly-continuous-injective, second claim. An isometry between
metric spaces is one-to-one. -/
theorem injective_of_isIsometryWrt {X Y : Type u}
    (ρ : X → X → ℝ) (σ : Y → Y → ℝ) (hρ : IsMetric ρ) (hσ : IsMetric σ) (f : X → Y)
    (hf : IsIsometryWrt ρ σ f) :
    Function.Injective f := by
  -- If `f x = f x'`, then `ρ x x' = σ (f x) (f x') = σ (f x) (f x) = 0`, so `x = x'` by (M1).
  intro x x' hxx'
  have h0 : ρ x x' = 0 := by
    rw [← hf x x', hxx']
    exact hσ.1.1 _
  exact hρ.2 x x' h0

end Engelking
