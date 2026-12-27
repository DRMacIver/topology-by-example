/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Pixley.Box
public import Mathlib.Topology.Semicontinuity.Hemicontinuity
import Mathlib.Tactic.Linarith

/-!
# A selection test for finite open covers

Attach a positive shell in ℓ¹ to each point of a space with a
finite open cover. A coordinate may be used only where its open
set is present. With squared sum at least 1/(n+1), a selection
of norm less than one yields an open shrinking of multiplicity
at most n+1. The coordinates above 1/(n+1) give the shrinking.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped lp

namespace TopologyByExample.Banach.Pixley

variable {K : Type*} {m n : ℕ}

open Classical in
/-- Indices of the cover members at x, considered as natural numbers. -/
def labels (U : Fin m → Set K) (x : K) : Finset ℕ :=
  (Finset.univ.filter (fun i ↦ x ∈ U i)).image Fin.val

variable {U : Fin m → Set K}

theorem mem_labels {x : K} {i : Fin m} : i.val ∈ labels U x ↔ x ∈ U i := by
  simp [labels, Fin.val_inj]

theorem labels_nonempty (hc : ⋃ i, U i = univ) (x : K) : (labels U x).Nonempty := by
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hc x
  exact ⟨i.val, mem_labels.mpr hi⟩

theorem lowerHemicontinuous_shell_labels [TopologicalSpace K] (ho : ∀ i, IsOpen (U i))
    (a : ℝ) : LowerHemicontinuous fun x ↦ shell (labels U x) a := by
  classical
  rw [lowerHemicontinuous_iff_isOpen_inter_nonempty]
  intro V _
  apply isOpen_iff_mem_nhds.mpr
  rintro x ⟨z, hz, hzV⟩
  have he : ∀ᶠ y in 𝓝 x, ∀ i ∈ {i | x ∈ U i}, y ∈ U i :=
    (toFinite _).eventually_all.mpr fun i hi ↦ (ho i).eventually_mem hi
  filter_upwards [he] with y hy
  refine ⟨z, shell_mono ?_ _ hz, hzV⟩
  rintro j hj
  obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hj
  exact mem_labels.mpr (hy i (Finset.mem_filter.mp hi).2)

/-- A point of the shell of small norm has a coordinate above
the minimum squared sum. -/
theorem exists_large_entry {s : Finset ℕ} {a : ℝ} (hp : 0 < a)
    {z : ℓ¹(ℕ, ℝ)} (hz : z ∈ shell s a) (hn : ‖z‖ < 1) :
    ∃ i ∈ s, a < z i := by
  by_contra! h
  have hle : energy s z ≤ a * ‖z‖ := by
    refine le_trans ?_ (mul_le_mul_of_nonneg_left
      (sum_le_hasSum s (fun _ _ ↦ norm_nonneg _) (hasSum_norm_one z)) hp.le)
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun i hi ↦ ?_
    rw [Real.norm_eq_abs, abs_of_nonneg (hz.1.1 i).1, sq]
    exact mul_le_mul_of_nonneg_right (h i hi) (hz.1.1 i).1
  exact (show a ≤ energy s z from hz.2).not_gt (hle.trans_lt
    ((mul_lt_mul_of_pos_left hn hp).trans_eq (mul_one a)))

/-- The number of coordinates above the threshold is bounded by
the ℓ¹ norm. -/
theorem ncard_large_entries {z : ℓ¹(ℕ, ℝ)} (hn : ‖z‖ < 1) (m n : ℕ) :
    {i : Fin m | 1 / ((n : ℝ) + 1) < z i.val}.ncard ≤ n + 1 := by
  let s := {i : Fin m | 1 / ((n : ℝ) + 1) < z i.val}
  let t := (s.toFinite.toFinset.image Fin.val)
  have he : s.ncard = t.card := by
    rw [show t = _ from rfl, Finset.card_image_of_injective _ Fin.val_injective,
      ← ncard_eq_toFinset_card]
  have h : t.card * (1 / ((n : ℝ) + 1)) ≤ ‖z‖ := by
    refine le_trans ?_ (sum_le_hasSum t (fun _ _ ↦ norm_nonneg _) (hasSum_norm_one z))
    rw [← nsmul_eq_mul, ← Finset.sum_const]
    refine Finset.sum_le_sum fun i hi ↦ ?_
    obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hi
    have hj' : 1 / ((n : ℝ) + 1) < z j.val := s.toFinite.mem_toFinset.mp hj
    exact hj'.le.trans (Real.le_norm_self _)
  change s.ncard ≤ n + 1
  rw [he]
  have hlt := h.trans_lt hn
  rw [← mul_div_assoc, mul_one, div_lt_one (by positivity)] at hlt
  exact_mod_cast hlt.le

/-- Small selections give low multiplicity shrinkings. -/
theorem shrinking_of_small_selection [TopologicalSpace K] {f : K → ℓ¹(ℕ, ℝ)}
    (hf : Continuous f) (hm : ∀ x, f x ∈ shell (labels U x) (1 / ((n : ℝ) + 1)))
    (hn : ∀ x, ‖f x‖ < 1) :
    ∃ V : Fin m → Set K, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧ (⋃ i, V i) = univ ∧
      ∀ x, {i : Fin m | x ∈ V i}.ncard ≤ n + 1 := by
  let V (i : Fin m) := {x | 1 / ((n : ℝ) + 1) < f x i.val}
  refine ⟨V, fun i ↦ isOpen_lt continuous_const ((continuous_entry i.val).comp hf),
    fun i x hx ↦ mem_labels.mp ?_, iUnion_eq_univ_iff.mpr fun x ↦ ?_,
    fun x ↦ ncard_large_entries (hn x) m n⟩
  · have h : 1 / ((n : ℝ) + 1) < f x i.val := hx
    exact by_contra fun hi ↦ (lt_trans (by positivity) h).ne' ((hm x).1.2 _ hi)
  · obtain ⟨j, hj, h⟩ := exists_large_entry (by positivity) (hm x) (hn x)
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hj
    exact ⟨i, h⟩

end TopologyByExample.Banach.Pixley
