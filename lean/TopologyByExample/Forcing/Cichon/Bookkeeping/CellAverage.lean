/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Bookkeeping.Coin

/-!
# An intersection of uniformly positive measure

Among r clopens, each of measure at least 3/k, there are at least r/k
whose intersection has measure at least `1 / (k * 2^r)`. The point of a
uniform lower bound is that we can choose how far to shift the thresholds
*before* reading the finitely many clopens to remove.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open MeasureTheory Set

namespace TopologyByExample.Forcing.Preparation.Random

/-- A lower bound on the mass of a sufficiently large intersection. -/
def reserve (r k : ℕ) : ℝ := ((k : ℝ) * 2 ^ r)⁻¹

theorem reserve_pos (r : ℕ) {k : ℕ} (hk : 0 < k) : 0 < reserve r k := by
  unfold reserve
  positivity

variable {ι : Type*} (r : Finset ι) (D : ι → Set Bits)

private def cell (t : Finset ι) : Set Bits :=
  {w | ∀ i ∈ r, w ∈ D i ↔ i ∈ t}

private theorem cell_clopen (hD : ∀ i ∈ r, IsClopen (D i)) (t : Finset ι) :
    IsClopen (cell r D t) := by
  classical
  have he : cell r D t = ⋂ i ∈ r, if i ∈ t then D i else (D i)ᶜ := by
    ext w
    simp only [cell, Set.mem_ofPred, Set.mem_iInter]
    exact forall_congr' fun i ↦ forall_congr' fun _ ↦ by by_cases h : i ∈ t <;> simp [h]
  rw [he]
  apply isClopen_biInter_finset
  intro i hi
  split_ifs
  · exact hD i hi
  · exact (hD i hi).compl

private theorem cell_sum (hD : ∀ i ∈ r, IsClopen (D i)) :
    ∑ t ∈ r.powerset, μ.real (cell r D t) = 1 := by
  classical
  have hd : PairwiseDisjoint (r.powerset : Set (Finset ι)) (cell r D) := by
    intro s hs t ht hne
    apply Set.disjoint_left.mpr
    intro w hws hwt
    apply hne
    exact Finset.ext fun i ↦ ⟨fun hi ↦
      (hwt i (Finset.mem_powerset.mp hs hi)).mp ((hws i (Finset.mem_powerset.mp hs hi)).mpr hi),
      fun hi ↦
      (hws i (Finset.mem_powerset.mp ht hi)).mp ((hwt i (Finset.mem_powerset.mp ht hi)).mpr hi)⟩
  have hu : (⋃ t ∈ r.powerset, cell r D t) = Set.univ := by
    refine eq_univ_of_forall fun w ↦ ?_
    let t := r.filter fun i ↦ w ∈ D i
    exact mem_iUnion₂.mpr ⟨t, Finset.mem_powerset.mpr (Finset.filter_subset _ _),
      fun i hi ↦ by simp [t, hi]⟩
  rw [← measureReal_biUnion_finset hd
    (fun t _ ↦ (cell_clopen r D hD t).isOpen.measurableSet), hu, probReal_univ]

private theorem mass_sum_le :
    ∑ i ∈ r, μ.real (D i) ≤ ∑ t ∈ r.powerset, (t.card : ℝ) * μ.real (cell r D t) := by
  classical
  have hx (i : ι) (hi : i ∈ r) :
      μ.real (D i) ≤ ∑ t ∈ r.powerset, if i ∈ t then μ.real (cell r D t) else 0 := by
    let f (t : Finset ι) : Set Bits := if i ∈ t then cell r D t else ∅
    have hsub : D i ⊆ ⋃ t ∈ r.powerset, f t := by
      intro w hw
      let t := r.filter fun j ↦ w ∈ D j
      have hit : i ∈ t := Finset.mem_filter.mpr ⟨hi, hw⟩
      refine mem_iUnion₂.mpr ⟨t, Finset.mem_powerset.mpr (Finset.filter_subset _ _), ?_⟩
      rw [show f t = cell r D t from ite_eq_left hit]
      exact fun j hj ↦ by simp [t, hj]
    refine (measureReal_mono hsub (measure_ne_top μ _)).trans
      ((measureReal_biUnion_finset_le _ _).trans ?_)
    refine Finset.sum_le_sum fun t _ ↦ ?_
    by_cases hit : i ∈ t <;> simp [f, hit]
  apply (Finset.sum_le_sum fun i hi ↦ hx i hi).trans
  rw [Finset.sum_comm]
  refine Finset.sum_le_sum fun t ht ↦ ?_
  rw [← Finset.sum_filter, Finset.filter_mem_eq_inter,
    Finset.inter_eq_right.mpr (Finset.mem_powerset.mp ht), Finset.sum_const, nsmul_eq_mul]

private theorem exists_cell (hr : r.Nonempty) (hD : ∀ i ∈ r, IsClopen (D i)) {k : ℕ}
    (hk : 0 < k) (h : ∀ i ∈ r, 3 ≤ k * μ.real (D i)) :
    ∃ t ∈ r.powerset, r.card ≤ k * t.card ∧ reserve r.card k ≤ μ.real (cell r D t) := by
  by_contra! hn
  have hε := reserve_pos r.card hk
  have htotal : (r.card : ℝ) * 3 ≤
      ∑ t ∈ r.powerset, (k : ℝ) * (t.card * μ.real (cell r D t)) := by
    rw [← Finset.mul_sum]
    refine le_trans ?_ (mul_le_mul_of_nonneg_left (mass_sum_le r D) (by positivity))
    rw [Finset.mul_sum]
    simpa only [Finset.sum_const, nsmul_eq_mul] using Finset.sum_le_sum h
  have hterm (t : Finset ι) (ht : t ∈ r.powerset) :
      (k : ℝ) * (t.card * μ.real (cell r D t)) ≤
        r.card * μ.real (cell r D t) + k * (r.card * reserve r.card k) := by
    by_cases hc : r.card ≤ k * t.card
    · refine le_add_of_nonneg_of_le (by positivity) ?_
      have hh : (t.card : ℝ) ≤ r.card := by
        exact_mod_cast Finset.card_le_card (Finset.mem_powerset.mp ht)
      exact mul_le_mul_of_nonneg_left
        (mul_le_mul hh (hn t ht hc).le measureReal_nonneg (by positivity)) (by positivity)
    · refine le_add_of_le_of_nonneg ?_ (by positivity)
      rw [← mul_assoc]
      apply mul_le_mul_of_nonneg_right _ measureReal_nonneg
      exact_mod_cast le_of_not_ge hc
  have hu : ∑ _ ∈ r.powerset, (k : ℝ) * (r.card * reserve r.card k) = r.card := by
    rw [Finset.sum_const, Finset.card_powerset, nsmul_eq_mul, Nat.cast_pow, Nat.cast_ofNat]
    unfold reserve
    field_simp
  have hh := htotal.trans (Finset.sum_le_sum hterm)
  rw [Finset.sum_add_distrib, hu, ← Finset.mul_sum, cell_sum r D hD, mul_one] at hh
  have hr' : 0 < (r.card : ℝ) := by exact_mod_cast Finset.card_pos.mpr hr
  linarith only [hr', hh]

/-- A uniform lower bound on each of a family of clopens yields a uniform
lower bound for the intersection of some sufficiently large subfamily. -/
theorem exists_intersection (hr : r.Nonempty) (hD : ∀ i ∈ r, IsClopen (D i)) {k : ℕ}
    (hk : 0 < k) (h : ∀ i ∈ r, 3 ≤ k * μ.real (D i)) :
    ∃ t ⊆ r, r.card ≤ k * t.card ∧ ∃ a : Set Bits, IsClopen a ∧
      reserve r.card k ≤ μ.real a ∧ ∀ i ∈ t, a ⊆ D i := by
  obtain ⟨t, ht, hsize, hcell⟩ := exists_cell r D hr hD hk h
  have htr := Finset.mem_powerset.mp ht
  exact ⟨t, htr, hsize, cell r D t, cell_clopen r D hD t, hcell,
    fun i hi _ hw ↦ (hw i (htr hi)).mpr hi⟩

end TopologyByExample.Forcing.Preparation.Random
