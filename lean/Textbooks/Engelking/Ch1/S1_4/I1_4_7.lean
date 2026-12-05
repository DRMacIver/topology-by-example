import Engelking.Glossary.Ch1

/-!
# Engelking 1.4.7: uniform limits of continuous functions

Item ids refer to `items/1.4.json`. Glossary conventions are as in `Engelking/Glossary/S1_4.lean`.
-/

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.4.7. A uniform limit of a sequence of continuous real-valued functions on `X`
is a continuous real-valued function. -/
theorem continuous_of_isUniformLimit_of_continuous {f : ℕ → X → ℝ} {g : X → ℝ}
    (hf : ∀ i, Continuous (f i)) (hg : IsUniformLimit f g) :
    Continuous g := by
  -- Continuity at each point, via the book's epsilon/3 argument.
  refine continuous_iff_continuousAt.2 fun x0 => ?_
  rw [ContinuousAt, Metric.tendsto_nhds]
  intro ε hε
  -- Choose k so that `f k` is within ε/3 of `g` everywhere (book's (1)).
  obtain ⟨k, hk⟩ := hg (ε / 3) (by positivity)
  -- `f k` is continuous at `x0`: a neighbourhood `U` of `x0` on which `f k` moves by less
  -- than ε/3 (book's (2)).
  have hU : ∀ᶠ x' in 𝓝 x0, dist (f k x') (f k x0) < ε / 3 :=
    Metric.tendsto_nhds.1 (hf k).continuousAt (ε / 3) (by positivity)
  filter_upwards [hU] with x' hx'
  have h1 : |g x0 - f k x0| < ε / 3 := hk x0 k le_rfl
  have h2 : |g x' - f k x'| < ε / 3 := hk x' k le_rfl
  rw [Real.dist_eq] at hx' ⊢
  obtain ⟨a1, a2⟩ := abs_lt.1 h1
  obtain ⟨b1, b2⟩ := abs_lt.1 h2
  obtain ⟨c1, c2⟩ := abs_lt.1 hx'
  exact abs_lt.2 ⟨by linarith, by linarith⟩

/-- Engelking 1.4.7. A uniform limit of a sequence of continuous functions from `X` to the unit
interval `I` is a real-valued function that is a continuous function from `X` to `I`: it is the
underlying real function of some continuous `I`-valued function on `X`. -/
theorem exists_continuous_unitInterval_of_isUniformLimitI {f : ℕ → X → unitInterval} {g : X → ℝ}
    (hf : ∀ i, Continuous (f i)) (hg : IsUniformLimitI f g) :
    ∃ h : X → unitInterval, Continuous h ∧ ∀ x, ((h x : unitInterval) : ℝ) = g x := by
  -- The real-valued limit is continuous, by the first theorem applied to the real parts.
  have hgc : Continuous g :=
    continuous_of_isUniformLimit_of_continuous
      (f := fun i x => ((f i x : unitInterval) : ℝ))
      (fun i => continuous_subtype_val.comp (hf i)) hg
  -- The limit takes values in `[0, 1]`: approximating terms lie there, and the limit is
  -- within any positive distance of them.
  have hb : ∀ x, g x ∈ Set.Icc (0 : ℝ) 1 := by
    intro x
    constructor
    · by_contra hneg
      push Not at hneg
      obtain ⟨k, hk⟩ := hg (-g x) (by linarith)
      have this : |g x - ((f k x : unitInterval) : ℝ)| < -g x := hk x k le_rfl
      have h0 : (0 : ℝ) ≤ ((f k x : unitInterval) : ℝ) := (f k x).property.1
      obtain ⟨d1, d2⟩ := abs_lt.1 this
      linarith
    · by_contra hgt
      push Not at hgt
      obtain ⟨k, hk⟩ := hg (g x - 1) (by linarith)
      have this : |g x - ((f k x : unitInterval) : ℝ)| < g x - 1 := hk x k le_rfl
      have h1 : ((f k x : unitInterval) : ℝ) ≤ 1 := (f k x).property.2
      obtain ⟨d1, d2⟩ := abs_lt.1 this
      linarith
  exact ⟨fun x => ⟨g x, hb x⟩, hgc.subtype_mk hb, fun x => rfl⟩

end Engelking
