/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeLift.Local
public import TopologyByExample.OpenProblems.Resolved.CubeLift.Boolean

/-!
# The strong Baire lifting problem for the cube of weight ℵ₁

The cylinder law makes local nullity measurable. Under the continuum
hypothesis there are at most ℵ₁ Baire sets, so the recursion over their
enumeration gives a strong lifting.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CubeLift

open MeasureTheory MeasurableSpace
open Cardinal hiding univ

attribute [local instance high] cubeMeas

private theorem real_measure {I : Type} (μ : Set (I → Bool) → ℝ)
    (hn : ∀ A, Baire A → 0 ≤ μ A) (he : μ ∅ = 0)
    (ha : ∀ f : ℕ → Set (I → Bool), (∀ n, Baire (f n)) →
      (∀ i j, i ≠ j → Disjoint (f i) (f j)) →
      Tendsto (fun k ↦ ∑ n ∈ Finset.range k, μ (f n)) atTop (𝓝 (μ (⋃ n, f n)))) :
    ∃ ν : Measure (I → Bool), ∀ A, MeasurableSet A → ν A = ENNReal.ofReal (μ A) := by
  refine ⟨Measure.ofMeasurable (fun A _ ↦ ENNReal.ofReal (μ A)) (by simp [he]) ?_,
    fun A hA ↦ Measure.ofMeasurable_apply A hA⟩
  intro f hf hd
  have hb (n) := baire_iff.mpr (hf n)
  have hp (n) : 0 ≤ μ (f n) := hn _ (hb n)
  have hs := (hasSum_iff_tendsto_nat_of_nonneg hp _).mpr (ha f hb (fun _ _ hij ↦ hd hij))
  exact (congrArg ENNReal.ofReal hs.tsum_eq.symm).trans
    (ENNReal.ofReal_tsum_of_nonneg hp hs.summable)

/-- Under CH the binary cube of weight ℵ₁ has a strong Baire lifting. -/
theorem op3275 (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PorterWoodsMonkSetTheory.CantorCubeOmegaOneStrongBaireLiftingZFC := by
  intro I hi
  dsimp only
  intro μ hn he ht hu ha
  obtain ⟨ν,hν⟩ := real_measure μ hn he ha
  have : IsFiniteMeasure ν := ⟨by simp [hν _ MeasurableSet.univ,ht]⟩
  have hv : Uniform ν := by
    intro s x
    rw [hν _ (meas_cyl s x)]
    exact congrArg ENNReal.ofReal (hu s x)
  have hc : #{A : Set (I → Bool) | MeasurableSet A} ≤ #OmegaOne :=
    (cube_card hi).trans (by simp [OmegaOne,hCH])
  obtain ⟨θ,hm,h₀,h₁,heq,hi',hn',hcl⟩ := lifting (local_cube hv) hc (fun _ ↦ meas_clopen)
  refine ⟨θ,fun A h ↦ ?_,h₀,h₁,fun A B hA hB h ↦ ?_,
    fun A B hA hB ↦ hi' A B (baire_iff.mp hA) (baire_iff.mp hB),
    fun A hA ↦ hn' A (baire_iff.mp hA),hcl⟩
  · obtain ⟨hθ,hnull⟩ := hm A (baire_iff.mp h)
    have hs := hθ.symmDiff (baire_iff.mp h)
    rw [hν _ hs,ENNReal.ofReal_eq_zero] at hnull
    exact ⟨baire_iff.mpr hθ,le_antisymm hnull (hn _ (baire_iff.mpr hs))⟩
  · refine heq A B (baire_iff.mp hA) (baire_iff.mp hB) ?_
    rw [hν _ ((baire_iff.mp hA).symmDiff (baire_iff.mp hB)),h,ENNReal.ofReal_zero]

end TopologyByExample.OpenProblems.Resolved.CubeLift
