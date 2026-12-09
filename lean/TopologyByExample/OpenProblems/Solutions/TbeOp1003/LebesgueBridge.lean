/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# Elementary null sets of reals are the Lebesgue null sets

Several catalogue statements define null subsets of `ℝ` elementarily: `N` is null when for every
`ε > 0` it is covered by open intervals `(a n, b n)` with `a n ≤ b n` whose lengths have all
partial sums below `ε`. This file proves that this is exactly `volume N = 0`
(`isElemNull_iff_volume_eq_zero`). The forward direction is countable subadditivity; the converse
unfolds Lebesgue measure as the Stieltjes outer measure of the identity (covers by half-open
intervals) and enlarges each half-open interval slightly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter MeasureTheory ENNReal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

/-- The elementary notion of a null set of reals used in the catalogue: for every `ε > 0` a cover
by open intervals `(a n, b n)`, `a n ≤ b n`, all of whose partial sums of lengths are `< ε`. -/
def IsElemNull (N : Set ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ a b : ℕ → ℝ, (∀ n, a n ≤ b n) ∧ N ⊆ ⋃ n, Ioo (a n) (b n) ∧
    ∀ k : ℕ, (Finset.range k).sum (fun n => b n - a n) < ε

/-- An elementary null set has measure at most every positive `ε`. -/
lemma volume_le_of_isElemNull {N : Set ℝ} (h : IsElemNull N) {ε : ℝ} (hε : 0 < ε) :
    volume N ≤ ENNReal.ofReal ε := by
  obtain ⟨a, b, hab, hcov, hsum⟩ := h ε hε
  have hnn : ∀ n, 0 ≤ b n - a n := fun n => sub_nonneg.2 (hab n)
  have hs : Summable fun n => b n - a n :=
    summable_of_sum_range_le hnn fun k => (hsum k).le
  calc volume N ≤ volume (⋃ n, Ioo (a n) (b n)) := measure_mono hcov
    _ ≤ ∑' n, volume (Ioo (a n) (b n)) := measure_iUnion_le _
    _ = ∑' n, ENNReal.ofReal (b n - a n) := by simp [Real.volume_Ioo]
    _ = ENNReal.ofReal (∑' n, (b n - a n)) := (ENNReal.ofReal_tsum_of_nonneg hnn hs).symm
    _ ≤ ENNReal.ofReal ε :=
      ENNReal.ofReal_le_ofReal (hs.tsum_le_of_sum_range_le fun k => (hsum k).le)

/-- Elementary null sets have Lebesgue measure zero. -/
theorem volume_eq_zero_of_isElemNull {N : Set ℝ} (h : IsElemNull N) : volume N = 0 := by
  refine le_antisymm (ENNReal.le_of_forall_pos_le_add fun ε hε _ => ?_) bot_le
  rw [zero_add]
  have := volume_le_of_isElemNull h (ε := ε) (by exact_mod_cast hε)
  simpa using this

/-- Lebesgue null sets are elementary null sets. -/
theorem isElemNull_of_volume_eq_zero {N : Set ℝ} (h : volume N = 0) : IsElemNull N := by
  intro ε hε
  -- a cover by sets of small total Stieltjes length
  have hout : StieltjesFunction.id.outer N = 0 := by
    obtain ⟨B, hNB, hBm, hB0⟩ := exists_measurable_superset_of_null h
    have hle : (inferInstance : MeasurableSpace ℝ) ≤
        StieltjesFunction.id.outer.caratheodory := by
      rw [BorelSpace.measurable_eq (α := ℝ)]; exact StieltjesFunction.id.borel_le_measurable
    have heq : (volume : Measure ℝ) = StieltjesFunction.id.outer.toMeasure hle :=
      Measure.ext_of_Ioc _ _ fun a b _ => by
        rw [MeasureTheory.toMeasure_apply _ _ measurableSet_Ioc, StieltjesFunction.outer_Ioc,
          Real.volume_Ioc]
        rfl
    have hB : StieltjesFunction.id.outer B = 0 := by
      rw [← MeasureTheory.toMeasure_apply _ hle hBm, ← heq, hB0]
    exact measure_mono_null hNB hB
  rw [StieltjesFunction.outer, OuterMeasure.ofFunction_apply] at hout
  have hpos : (0 : ℝ≥0∞) < ENNReal.ofReal (ε / 4) := ENNReal.ofReal_pos.2 (by linarith)
  rw [← hout] at hpos
  obtain ⟨t, ht⟩ := iInf_lt_iff.1 hpos
  obtain ⟨hcov, hsum⟩ := iInf_lt_iff.1 ht
  -- each piece lies in a half-open interval of almost the same length
  have hfin : ∀ n, StieltjesFunction.id.length (t n) < ⊤ := fun n =>
    lt_of_le_of_lt (le_tsum (fun i => StieltjesFunction.id.length (t i)) n)
      (hsum.trans ENNReal.ofReal_lt_top)
  have hpiece : ∀ n, ∃ c d : ℝ, t n ⊆ Ioc c d ∧ c ≤ d ∧
      ENNReal.ofReal (d - c) < StieltjesFunction.id.length (t n) +
        ENNReal.ofReal (ε / 8 * (1 / 2) ^ n) := by
    intro n
    have hδ : (0 : ℝ≥0∞) < ENNReal.ofReal (ε / 8 * (1 / 2) ^ n) :=
      ENNReal.ofReal_pos.2 (by positivity)
    have hlt : StieltjesFunction.id.length (t n) <
        StieltjesFunction.id.length (t n) + ENNReal.ofReal (ε / 8 * (1 / 2) ^ n) :=
      ENNReal.lt_add_right (hfin n).ne hδ.ne'
    rw [StieltjesFunction.length_eq] at hlt
    obtain ⟨c, hc⟩ := iInf_lt_iff.1 hlt
    obtain ⟨d, hd⟩ := iInf_lt_iff.1 hc
    obtain ⟨hsub, hcd⟩ := iInf_lt_iff.1 hd
    have hbot : (botSet : Set ℝ) = ∅ := by
      ext x; exact iff_of_false (fun hx => not_isBot x hx) (notMem_empty x)
    rw [hbot, sdiff_empty] at hsub
    refine ⟨c, max c d, hsub.trans (Ioc_subset_Ioc_right (le_max_right _ _)), le_max_left _ _,
      ?_⟩
    rw [StieltjesFunction.length_eq]
    rcases le_total c d with hle | hle
    · rw [max_eq_right hle]; exact hcd
    · rw [max_eq_left hle, sub_self, ENNReal.ofReal_zero]
      exact lt_of_le_of_lt bot_le hlt
  choose c d hsub hcd hlen using hpiece
  refine ⟨c, fun n => d n + ε / 8 * (1 / 2) ^ n, fun n => by
    have : 0 ≤ ε / 8 * (1 / 2 : ℝ) ^ n := by positivity
    linarith [hcd n], ?_, ?_⟩
  · intro x hx
    obtain ⟨n, hxn⟩ := mem_iUnion.1 (hcov hx)
    obtain ⟨h₁, h₂⟩ := hsub n hxn
    have : 0 < ε / 8 * (1 / 2 : ℝ) ^ n := by positivity
    exact mem_iUnion.2 ⟨n, h₁, by linarith⟩
  · intro k
    -- compare with the total length in `ℝ≥0∞`
    have hk : ENNReal.ofReal ((Finset.range k).sum fun n => d n - c n) ≤ ENNReal.ofReal (ε / 4) +
        ENNReal.ofReal (ε / 4) := by
      rw [ENNReal.ofReal_sum_of_nonneg fun n _ => sub_nonneg.2 (hcd n)]
      calc (Finset.range k).sum (fun n => ENNReal.ofReal (d n - c n))
          ≤ (Finset.range k).sum (fun n => StieltjesFunction.id.length (t n) +
              ENNReal.ofReal (ε / 8 * (1 / 2) ^ n)) :=
            Finset.sum_le_sum fun n _ => (hlen n).le
        _ = (Finset.range k).sum (fun n => StieltjesFunction.id.length (t n)) +
              (Finset.range k).sum (fun n => ENNReal.ofReal (ε / 8 * (1 / 2) ^ n)) :=
            Finset.sum_add_distrib
        _ ≤ ENNReal.ofReal (ε / 4) + ENNReal.ofReal (ε / 4) := by
          gcongr
          · exact (sum_le_tsum _).trans hsum.le
          · rw [← ENNReal.ofReal_sum_of_nonneg fun n _ => by positivity]
            refine ENNReal.ofReal_le_ofReal ?_
            rw [← Finset.mul_sum]
            have hg : (Finset.range k).sum (fun n => (1 / 2 : ℝ) ^ n) ≤ 2 := by
              have := sum_geometric_two_le k
              simpa [one_div] using this
            nlinarith
    rw [← ENNReal.ofReal_add (by linarith) (by linarith)] at hk
    have hk' := (ENNReal.ofReal_le_ofReal_iff (by linarith)).1 hk
    have hgeom : (Finset.range k).sum (fun n => ε / 8 * (1 / 2 : ℝ) ^ n) ≤ ε / 4 := by
      rw [← Finset.mul_sum]
      have : (Finset.range k).sum (fun n => (1 / 2 : ℝ) ^ n) ≤ 2 := by
        have := sum_geometric_two_le k
        simpa [one_div] using this
      nlinarith
    -- the enlarged lengths
    have hsplit : (Finset.range k).sum (fun n => d n + ε / 8 * (1 / 2) ^ n - c n) =
        (Finset.range k).sum (fun n => d n - c n) +
          (Finset.range k).sum (fun n => ε / 8 * (1 / 2 : ℝ) ^ n) := by
      rw [← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun n _ => by ring
    change (Finset.range k).sum (fun n => d n + ε / 8 * (1 / 2) ^ n - c n) < ε
    rw [hsplit]
    linarith

/-- **Elementary null sets of reals are exactly the Lebesgue null sets.** -/
theorem isElemNull_iff_volume_eq_zero (N : Set ℝ) : IsElemNull N ↔ volume N = 0 :=
  ⟨volume_eq_zero_of_isElemNull, isElemNull_of_volume_eq_zero⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1003
