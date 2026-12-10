/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3279.Windows
import Mathlib.MeasureTheory.Group.Measure
import Mathlib.Topology.MetricSpace.Lipschitz

/-!
# Matching the unbounded end

If an open cover of a subgroup has finite total length, translating its far tail back gives
open representatives of the positive half-line of arbitrarily small length. Enlarging one by
an initial interval fills any prescribed finite length.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3279

open Set MeasureTheory Topology Filter
open scoped ENNReal
noncomputable section

private theorem small_tail {G : AddSubgroup ℝ} (hd : Dense (G : Set ℝ)) {W : Set ℝ}
    (ho : IsOpen W) (hf : volume W ≠ ∞) (hc : ∀ x ∈ G, x ≠ 0 → x ∈ W)
    (a : ℝ) {v : ℝ≥0∞} (hv : 0 < v) :
    ∃ S : Set ℝ, IsOpen S ∧ S ⊆ Ioi a ∧ (∀ x ∈ G, a < x → x ∈ S) ∧ volume S < v := by
  let S (n : ℕ) := W ∩ Ioi (n : ℝ)
  have hempty : (⋂ n, S n) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    obtain ⟨n, hn⟩ := exists_nat_gt x
    exact hn.not_gt (mem_iInter.mp hx n).2
  have ht := tendsto_measure_iInter_atTop (μ := volume) (s := S)
    (fun _ ↦ (ho.inter (isOpen_Ioi' _)).measurableSet.nullMeasurableSet)
    (fun i j hij ↦ inter_subset_inter_right _ (Ioi_subset_Ioi (Nat.cast_le.mpr hij)))
    ⟨0, ((measure_mono inter_subset_left).trans_lt hf.lt_top).ne⟩
  rw [hempty, measure_empty] at ht
  obtain ⟨n, hn⟩ := (ht.eventually_lt_const hv).exists
  obtain ⟨b, hb, hb', _⟩ := hd.exists_between (show (n : ℝ) - a < n - a + 1 by linarith)
  let T := Ioi a ∩ (fun x : ℝ ↦ x + b) ⁻¹' S n
  refine ⟨T, isOpen_Ioi.inter ((ho.inter isOpen_Ioi).preimage (by fun_prop)),
    inter_subset_left, ?_, ?_⟩
  · intro x hx hax
    have hn' : (n : ℝ) < x + b := by linarith
    exact ⟨hax, hc _ (G.add_mem hx hb) (by linarith [Nat.cast_nonneg (α := ℝ) n]), hn'⟩
  · calc
      volume T ≤ volume ((fun x : ℝ ↦ x + b) ⁻¹' S n) := measure_mono inter_subset_right
      _ = volume (S n) := measure_preimage_add_right volume b _
      _ < v := hn

private theorem pad {S : Set ℝ} (hf : volume S ≠ ∞) (a : ℝ) {v : ℝ}
    (hv : volume.real S ≤ v) : ∃ t, volume.real (S ∪ Ioo a t) = v := by
  let f t := volume.real (S ∪ Ioo a t)
  have hfin t : volume (S ∪ Ioo a t) ≠ ∞ :=
    (measure_union_lt_top hf.lt_top measure_Ioo_lt_top).ne
  have mono : Monotone f := fun s t h ↦
    measureReal_mono (union_subset_union_right _ (Ioo_subset_Ioo le_rfl h)) (hfin t)
  have bound {s t : ℝ} (hst : s ≤ t) : f t ≤ f s + (t - s) := by
    have hs : S ∪ Ioo a t ⊆ (S ∪ Ioo a s) ∪ Icc s t := by
      rintro x (hx | hx)
      · exact Or.inl (Or.inl hx)
      · by_cases hh : x < s
        · exact Or.inl (Or.inr ⟨hx.1, hh⟩)
        · exact Or.inr ⟨le_of_not_gt hh, hx.2.le⟩
    calc
      f t ≤ volume.real ((S ∪ Ioo a s) ∪ Icc s t) :=
        measureReal_mono hs (measure_union_lt_top (hfin s).lt_top measure_Icc_lt_top).ne
      _ ≤ f s + volume.real (Icc s t) := measureReal_union_le _ _
      _ = _ := by rw [Real.volume_real_Icc_of_le hst]
  have hc : LipschitzWith 1 f := by
    refine LipschitzWith.of_dist_le_mul fun x y ↦ ?_
    simp only [NNReal.coe_one, one_mul, Real.dist_eq]
    rcases le_total y x with h | h
    · rw [abs_of_nonneg (sub_nonneg.mpr (mono h)), abs_of_nonneg (sub_nonneg.mpr h)]
      linarith [bound h]
    · rw [abs_of_nonpos (sub_nonpos.mpr (mono h)), abs_of_nonpos (sub_nonpos.mpr h)]
      linarith [bound h]
  have hv' : 0 ≤ v := measureReal_nonneg.trans hv
  have hbig : v ≤ f (a + v) := by
    calc
      v = volume.real (Ioo a (a + v)) := by rw [Real.volume_real_Ioo]; simp [hv']
      _ ≤ _ := measureReal_mono subset_union_right (hfin _)
  exact intermediate_value_univ a (a + v) hc.continuous ⟨by simpa [f] using hv, hbig⟩

/-- If the smaller transversal has at most the volume of the larger one, the exterior of a
window in the larger transversal has the same length as an open representative of a half-line.
Here the two transversals together cover the nonzero subgroup elements. -/
theorem exists_tail_representative {G : AddSubgroup ℝ} (hd : Dense (G : Set ℝ))
    {U V : Set ℝ} (hu : IsOpen U) (hv : IsOpen V) (hsize : volume V ≤ volume U)
    (hcov : ∀ x ∈ G, x ≠ 0 → x ∈ U ∪ V) (w : CutWindow G U)
    (hne : (U \ Icc w.l w.r).Nonempty) :
    ∃ T : Set ℝ, IsOpen T ∧ T ⊆ Ioi w.mass ∧ (∀ x ∈ G, w.mass < x → x ∈ T) ∧
      volume T = volume (U \ Icc w.l w.r) := by
  let O := U \ Icc w.l w.r
  by_cases hh : volume O = ∞
  · exact ⟨Ioi w.mass, isOpen_Ioi, Subset.rfl, fun _ _ hx ↦ hx, Real.volume_Ioi.trans hh.symm⟩
  have huf : volume U ≠ ∞ := by
    apply ne_top_of_le_ne_top (show volume (O ∪ Icc w.l w.r) ≠ ∞ from
      (measure_union_lt_top (lt_top_iff_ne_top.mpr hh) measure_Icc_lt_top).ne)
    exact measure_mono (show U ⊆ O ∪ Icc w.l w.r from fun x hx ↦ by
      by_cases hi : x ∈ Icc w.l w.r
      · exact Or.inr hi
      · exact Or.inl ⟨hx, hi⟩)
  have hwf := (measure_union_lt_top huf.lt_top (hsize.trans_lt huf.lt_top)).ne
  have hop : 0 < volume O := (hu.sdiff isClosed_Icc).measure_pos volume hne
  obtain ⟨S, hs, hSi, hSG, hsvol⟩ := small_tail hd (hu.union hv) hwf hcov w.mass hop
  have hsf := hsvol.ne_top
  obtain ⟨t, ht⟩ := pad hsf w.mass (ENNReal.toReal_mono hh hsvol.le)
  refine ⟨S ∪ Ioo w.mass t, hs.union isOpen_Ioo, union_subset hSi Ioo_subset_Ioi_self,
    fun x hx h ↦ Or.inl (hSG x hx h), ?_⟩
  rw [← ofReal_measureReal (measure_union_lt_top hsf.lt_top measure_Ioo_lt_top).ne, ht]
  exact ofReal_measureReal hh

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3279

