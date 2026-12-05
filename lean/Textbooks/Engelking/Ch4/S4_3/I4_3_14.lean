import Engelking.Glossary.Ch4

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.3.14. Every metric space `(X, ρ)` is isometric to a subspace of some complete metric space:
there is a complete metric `σ` on a set `Z` and an isometry of `(X, ρ)` into `(Z, σ)`, whose image is then a
subspace of `(Z, σ)` isometric to `(X, ρ)`. -/
theorem exists_complete_metric_isometric_embedding {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ) :
    ∃ (Z : Type u) (σ : Z → Z → ℝ), IsMetric σ ∧ IsCompleteMetric σ ∧
      ∃ f : X → Z, IsIsometryWrt ρ σ f := by
  -- Give `X` the topology of the metric space `(X, ρ)`, i.e. the Mathlib metric space with `dist = ρ`.
  let _ : MetricSpace X := hρ.toMetricSpace
  -- The book's space `(Y, σ)` of bounded continuous real functions on `X` with the sup metric.
  -- Its completeness is the book's 4.3.13 specialised to `Y = ℝ`; Mathlib provides it directly
  -- (4.3.13 needs `Y` in the same universe as `X`, which `ℝ` is not).
  refine ⟨BoundedContinuousFunction X ℝ, dist,isMetric_dist, isCompleteMetric_dist_iff.2 inferInstance, ?_⟩
  rcases isEmpty_or_nonempty X with hE | ⟨⟨a⟩⟩
  · exact ⟨fun x => isEmptyElim x, fun x => isEmptyElim x⟩
  have hR : ∀ y : X, Continuous (fun z : X => ρ z y) := fun y => continuous_id.dist continuous_const
  -- The function `f_x(z) = ρ(z, x) - ρ(z, a)`, which is bounded by `ρ(a, x)` in absolute value.
  have hb : ∀ x z : X, |ρ z x - ρ z a| ≤ ρ a x := by
    intro x z
    rw [abs_le]
    constructor
    · linarith [hρ.1.2.2.2 z x a, hρ.1.2.2.1 x a]
    · linarith [hρ.1.2.2.2 z a x]
  let F : X → BoundedContinuousFunction X ℝ := fun x =>
    BoundedContinuousFunction.mkOfBound ⟨fun z => ρ z x - ρ z a, (hR x).sub (hR a)⟩ (2 * ρ a x)
      (fun z w => by
        show dist (ρ z x - ρ z a) (ρ w x - ρ w a) ≤ 2 * ρ a x
        rw [Real.dist_eq]
        have h1 := abs_le.1 (hb x z)
        have h2 := abs_le.1 (hb x w)
        rw [abs_le]
        constructor <;> linarith [h1.1, h1.2, h2.1, h2.2])
  refine ⟨F, fun x y => ?_⟩
  -- Pointwise distances of `f_x` and `f_y` are at most `ρ(x, y)` by the triangle inequality.
  have hterm : ∀ z : X, dist (F x z) (F y z) ≤ ρ x y := by
    intro z
    show dist (ρ z x - ρ z a) (ρ z y - ρ z a) ≤ ρ x y
    rw [Real.dist_eq, abs_le]
    constructor
    · linarith [hρ.1.2.2.2 z x y, hρ.1.2.2.2 z y x, hρ.1.2.2.1 y x]
    · linarith [hρ.1.2.2.2 z y x, hρ.1.2.2.2 z x y, hρ.1.2.2.1 y x]
  -- At the point `y` the distance is exactly `ρ(x, y)`.
  have hdiag : dist (F x y) (F y y) = ρ x y := by
    show dist (ρ y x - ρ y a) (ρ y y - ρ y a) = ρ x y
    have e : (ρ y x - ρ y a) - (0 - ρ y a) = ρ y x := by ring
    rw [Real.dist_eq, hρ.1.1 y, e, abs_of_nonneg (hρ.1.2.1 y x), hρ.1.2.2.1 y x]
  apply le_antisymm
  · exact (BoundedContinuousFunction.dist_le (hρ.1.2.1 x y)).2 hterm
  · calc ρ x y = dist (F x y) (F y y) := hdiag.symm
      _ ≤ dist (F x) (F y) := BoundedContinuousFunction.dist_coe_le_dist y

end Engelking
