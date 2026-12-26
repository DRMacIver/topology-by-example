/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Banach.Selection.Cover.Spike
import Mathlib.Tactic.Linarith

/-!
# Disjoint open sets from a selected array

A nonempty set of leading entries consists of entries with mass
above one that strictly exceed every entry outside the set. For
a given row and size these sets give disjoint open regions. The
row budget bounds the number of labels that can lead at once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.BanachCK

namespace TopologyByExample.Banach.CoverSelection

variable {ι : Type*} [TopologicalSpace ι]

/-- A neighborhood in which the same finite set of labels leads. -/
def leaders (n : ℕ) (s : Finset ι) : Set (Grid ι) :=
  interior {z | ∀ i ∈ s, 1 < mass z n i ∧ ∀ j ∉ s, mass z n j < mass z n i}

/-- Two simultaneous sets of leaders of equal size coincide. -/
theorem eq_of_mem_leaders {s t : Finset ι} (hc : s.card = t.card)
    {z : Grid ι} {n : ℕ} (hs : z ∈ leaders n s) (ht : z ∈ leaders n t) : s = t := by
  have h (i) (hi : i ∈ s) : i ∈ t := by
    by_contra hit
    have hsub : t ⊆ s := by
      intro j hj
      by_contra hjs
      exact (interior_subset hs i hi).2 j hjs |>.not_ge
        (((interior_subset ht j hj).2 i hit).le)
    exact hit ((Finset.eq_of_subset_of_card_le hsub hc.le).symm ▸ hi)
  exact Finset.eq_of_subset_of_card_le h hc.ge

/-- Each leading label has a nonzero entry. -/
theorem ne_zero_of_mem_leaders {z : Grid ι} {n : ℕ} {s : Finset ι} (hz : z ∈ leaders n s)
    {i : ι} (hi : i ∈ s) : z (n, i) ≠ 0 := by
  intro h
  have hl : 1 < mass z n i := (interior_subset hz i hi).1
  norm_num [mass, h] at hl

/-- Changes in any row are uniformly controlled by the ambient distance. -/
theorem mass_le_add_dist (z w : Grid ι) (n : ℕ) (j : ι) :
    mass w n j ≤ mass z n j + (n + 1 : ℝ) ^ 2 * dist w z := by
  rw [mass, mass, ← mul_add]
  apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
  have h := dist_c0_apply_le w z (n, j)
  rw [Real.dist_eq] at h
  linarith [le_abs_self (w (n, j) - z (n, j))]

/-- At a fixed row, the exact set of entries above one leads on a neighborhood. -/
theorem mem_leaders_of_threshold {z : Grid ι} {n : ℕ} {s : Finset ι}
    (hs : ∀ i, i ∈ s ↔ 1 < mass z n i) : z ∈ leaders n s := by
  have hg : ∀ᶠ w in 𝓝 z, ∀ i ∈ (s : Set ι),
      1 + (n + 1 : ℝ) ^ 2 * dist w z < mass w n i := by
    refine s.finite_toSet.eventually_all.mpr fun i hi ↦ ?_
    have ho : IsOpen {w : Grid ι | 1 + (n + 1 : ℝ) ^ 2 * dist w z < mass w n i} :=
      isOpen_lt (continuous_const.add (continuous_const.mul
        (continuous_id.dist continuous_const))) (continuous_mass n i)
    exact ho.eventually_mem (by simpa using (hs i).mp hi)
  apply mem_interior_iff_mem_nhds.mpr
  filter_upwards [hg] with w hw
  intro i hi
  refine ⟨(le_add_of_nonneg_right (by positivity)).trans_lt (hw i hi), fun j hj ↦ ?_⟩
  exact (mass_le_add_dist z w n j).trans_lt
    ((add_le_add_left (le_of_not_gt (mt (hs j).mpr hj)) _).trans_lt (hw i hi))

variable [DiscreteTopology ι]

/-- Every array in the target has a nonempty set of leaders in some
row, with cardinality at most the row number plus one. -/
theorem exists_leaders {z : Grid ι} (hz : z ∈ Target ι) :
    ∃ (n : ℕ) (s : Finset ι), s.Nonempty ∧ s.card ≤ n + 1 ∧ z ∈ leaders n s := by
  obtain ⟨n, i, hi⟩ := hz.2 1
  let A := {j : ι | 1 < mass z n j}
  have hp : 0 < (n + 1 : ℝ) ^ 2 := by positivity
  have hf : A.Finite := by
    refine ((C0.finite_norm_ge z (div_pos zero_lt_one hp)).preimage
      (f := fun j : ι ↦ (n, j)) (fun _ _ _ _ h ↦ (Prod.mk.inj h).2)).subset ?_
    intro j hj
    change 1 / (n + 1 : ℝ) ^ 2 ≤ ‖z (n, j)‖
    rw [Real.norm_eq_abs, div_le_iff₀ hp, mul_comm, abs_of_nonneg (hz.1.1 _)]
    exact (show 1 < mass z n j from hj).le
  let s := hf.toFinset
  have hs (j) : j ∈ s ↔ 1 < mass z n j := hf.mem_toFinset
  refine ⟨n, s, ⟨i, (hs i).mpr hi⟩, ?_, mem_leaders_of_threshold hs⟩
  have hc := (Finset.sum_le_sum (fun j hj ↦ ((hs j).mp hj).le)).trans (hz.1.2 n s)
  simp only [Finset.sum_const, nsmul_eq_mul, mul_one] at hc
  exact_mod_cast hc

end TopologyByExample.Banach.CoverSelection
