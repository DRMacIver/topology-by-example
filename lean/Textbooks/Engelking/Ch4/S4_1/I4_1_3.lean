import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_1.I4_1_2

open Set Topology

namespace Engelking

universe u

/-- Truncated triangle inequality: `min (1/2) (a + b) ≤ min (1/2) a + min (1/2) b` for `a, b ≥ 0`. -/
private theorem min_half_tri (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    min (1 / 2 : ℝ) (a + b) ≤ min (1 / 2 : ℝ) a + min (1 / 2 : ℝ) b := by
  simp only [min_def]
  split_ifs <;> linarith

/-- Engelking 4.1.3. Every metric on a set `X` is equivalent to some metric on `X` that is bounded
by `1`. (Bounded by `1` is read strictly, as `δ(X) < 1`; see the glossary's `IsBoundedByReal`.) -/
theorem exists_isMetric_equivalent_isBoundedByReal_one {X : Type u} (ρ : X → X → ℝ)
    (hρ : IsMetric ρ) :
    ∃ ρ₁ : X → X → ℝ, IsMetric ρ₁ ∧ EquivalentMetrics ρ ρ₁ ∧ IsBoundedByReal ρ₁ 1 := by
  -- The book truncates at `1`, but for `δ(X) < 1` (strict) the truncation level must be below `1`
  -- (e.g. on `ℝ` the truncation at `1` has diameter exactly `1`). We truncate at `1/2`; the
  -- argument is the same.
  have hρ0 := hρ
  obtain ⟨⟨h1, h2, h3, h4⟩, h5⟩ := hρ
  have hM : IsMetric (fun x y => min (1 / 2 : ℝ) (ρ x y)) := by
    refine ⟨⟨fun x => ?_, fun x y => le_min (by norm_num) (h2 x y), fun x y => ?_,
      fun x y z => ?_⟩, fun x y hxy => ?_⟩
    · show min (1 / 2 : ℝ) (ρ x x) = 0
      rw [h1 x]
      exact min_eq_right (by norm_num)
    · show min (1 / 2 : ℝ) (ρ x y) = min (1 / 2 : ℝ) (ρ y x)
      rw [h3 x y]
    · show min (1 / 2 : ℝ) (ρ x z) ≤ min (1 / 2 : ℝ) (ρ x y) + min (1 / 2 : ℝ) (ρ y z)
      exact (min_le_min_left _ (h4 x y z)).trans (min_half_tri _ _ (h2 x y) (h2 y z))
    · apply h5 x y
      by_contra hne
      have hpos : 0 < ρ x y := lt_of_le_of_ne (h2 x y) (Ne.symm hne)
      have hm : 0 < min (1 / 2 : ℝ) (ρ x y) := lt_min (by norm_num) hpos
      exact absurd hxy hm.ne'
  refine ⟨fun x y => min (1 / 2 : ℝ) (ρ x y), hM, ?_, ?_⟩
  · -- Equivalence through convergent sequences (4.1.2): both metrics have the same convergent
    -- sequences, since `min (1/2, t) → 0` iff `t → 0` for `t ≥ 0`.
    refine (equivalentMetrics_iff_same_convergence hρ0 hM).2 ?_
    intro x s
    unfold ConvergesTo
    constructor
    · intro hf
      have h : Filter.Tendsto (fun i => min (1 / 2 : ℝ) (ρ x (s i))) Filter.atTop
          (nhds (min (1 / 2 : ℝ) 0)) :=
        Filter.Tendsto.min tendsto_const_nhds hf
      rw [min_eq_right (by norm_num : (0 : ℝ) ≤ 1 / 2)] at h
      exact h
    · intro hg
      rw [tendsto_order] at hg ⊢
      refine ⟨fun a ha => Filter.Eventually.of_forall fun i =>
        lt_of_lt_of_le ha (h2 x (s i)), fun a ha => ?_⟩
      have hm : 0 < min a (1 / 2 : ℝ) := lt_min ha (by norm_num)
      filter_upwards [hg.2 _ hm] with i hi
      have hi' : min (1 / 2 : ℝ) (ρ x (s i)) < min a (1 / 2 : ℝ) := hi
      rcases le_total (1 / 2 : ℝ) (ρ x (s i)) with h' | h'
      · rw [min_eq_left h'] at hi'
        linarith [min_le_right a (1 / 2 : ℝ)]
      · rw [min_eq_right h'] at hi'
        linarith [min_le_left a (1 / 2 : ℝ)]
  · -- Boundedness: every value is at most `1/2 < 1`.
    show diam (fun x y => min (1 / 2 : ℝ) (ρ x y)) univ < ENNReal.ofReal 1
    refine lt_of_le_of_lt (b := ENNReal.ofReal (1 / 2)) ?_ ?_
    · exact iSup₂_le fun x _ => iSup₂_le fun y _ =>
        ENNReal.ofReal_le_ofReal (min_le_left _ _)
    · rw [ENNReal.ofReal_lt_ofReal_iff one_pos]
      norm_num

end Engelking
