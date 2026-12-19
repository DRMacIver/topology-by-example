/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart03

/-!
# Barycentric coordinates for an order of nonempty sets

A weighted chain of sets determines the probability that each coordinate
belongs to the set. These probabilities recover the chain and its weights.
Conversely they may be prescribed provided all their positive threshold sets
are allowed vertices of the order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section


namespace TopologyByExample.CWTube.Layers

open McCord

variable {P C : Type} [PartialOrder P] [Fintype P] (has : P → C → Prop)

open Classical in
/-- The total weight of vertices containing a specified coordinate. -/
def mass (w : Realization P) (i : C) : ℝ :=
  ∑ p, if has p i then w.weight p else 0

theorem continuous_mass (i : C) : Continuous (fun w ↦ mass has w i) := by
  refine continuous_finsetSum _ fun p _ ↦ ?_
  by_cases h : has p i
  · simpa only [ite_eq_left h] using Realization.continuous_weight p
  · simp only [ite_eq_right h]
    exact continuous_const

theorem mass_nonneg (w : Realization P) (i : C) : 0 ≤ mass has w i := by
  classical
  exact Finset.sum_nonneg fun p _ ↦ ite_nonneg (w.weight_nonneg p) le_rfl

theorem mass_le (w : Realization P) (i : C) : mass has w i ≤ 1 := by
  rw [← w.sum_weight]
  refine Finset.sum_le_sum fun p _ ↦ ?_
  split
  · exact le_rfl
  · exact w.weight_nonneg p

theorem exists_least (w : Realization P) :
    ∃ p, 0 < w.weight p ∧ ∀ q, 0 < w.weight q → p ≤ q := by
  obtain ⟨a, ha⟩ := w.exists_pos_weight
  obtain ⟨p, _, hp⟩ := Finite.exists_le_maximal
    (p := fun q : Pᵒᵈ ↦ 0 < w.weight q) (a := a) ha
  exact ⟨p, hp.1, fun q hq ↦ (w.weight_comparable hp.1 hq).elim id (hp.2 hq)⟩

theorem mass_one (w : Realization P) (i : C)
    (h : ∀ p, 0 < w.weight p → has p i) : mass has w i = 1 := by
  rw [← w.sum_weight]
  refine Finset.sum_congr rfl fun p _ ↦ ?_
  split
  · rfl
  · rename_i hp
    exact le_antisymm (w.weight_nonneg p) (not_lt.mp (mt (h p) hp))

variable (href : ∀ p q, p ≤ q ↔ ∀ i, has p i → has q i)

include href in
theorem mass_zero (w : Realization P) (i : C) (h : ¬has w.greatestVertex i) :
    mass has w i = 0 := by
  refine Finset.sum_eq_zero fun p _ ↦ ?_
  split
  · rename_i hp
    exact le_antisymm (not_lt.mp fun hw ↦ h ((href _ _).mp (w.le_greatestVertex hw) i hp))
      (w.weight_nonneg p)
  · rfl

open Classical in
private def tail (w : Realization P) (p : P) : ℝ :=
  ∑ q, if p ≤ q then w.weight q else 0

include href in
private theorem tail_le (w : Realization P) {p : P} {i : C} (hi : has p i) :
    tail w p ≤ mass has w i := by
  classical
  refine Finset.sum_le_sum fun q _ ↦ ?_
  by_cases h : p ≤ q
  · rw [ite_eq_left h, ite_eq_left ((href _ _).mp h i hi)]
  · rw [ite_eq_right h]
    exact ite_nonneg (w.weight_nonneg q) le_rfl

variable (hne : ∀ p, ∃ i, has p i)

include href hne in
private theorem attain (w : Realization P) (p : P) :
    ∃ i, has p i ∧ tail w p = mass has w i := by
  classical
  suffices h : ∃ i, has p i ∧ ∀ q, 0 < w.weight q → has q i → p ≤ q by
    obtain ⟨i, hi, hi'⟩ := h
    refine ⟨i, hi, Finset.sum_congr rfl fun q _ ↦ ?_⟩
    rcases (w.weight_nonneg q).eq_or_lt with hq | hq
    · simp only [← hq, ite_self]
    · exact if_congr ⟨fun h ↦ (href _ _).mp h i hi, hi' q hq⟩ rfl rfl
  by_cases h : ∃ q, 0 < w.weight q ∧ ¬p ≤ q
  · obtain ⟨a, ha⟩ := h
    obtain ⟨q, _, hq⟩ := Finite.exists_le_maximal (p := fun q ↦ 0 < w.weight q ∧ ¬p ≤ q) ha
    have hq' := mt (href p q).mpr hq.1.2
    push Not at hq'
    obtain ⟨i, hi, hni⟩ := hq'
    refine ⟨i, hi, fun r hr hir ↦ ?_⟩
    by_contra hpr
    have hrq : r ≤ q := (w.weight_comparable hr hq.1.1).elim id (hq.2 ⟨hr, hpr⟩)
    exact hni ((href _ _).mp hrq i hir)
  · obtain ⟨i, hi⟩ := hne p
    exact ⟨i, hi, fun q hq _ ↦ Classical.byContradiction fun hn ↦ h ⟨q, hq, hn⟩⟩

private theorem tail_inj {w z : Realization P} (h : ∀ p, tail w p = tail z p) : w = z := by
  apply Subtype.ext
  funext a
  classical
  change w.weight a = z.weight a
  by_contra ha
  obtain ⟨p, _, hp⟩ := Finite.exists_le_maximal (p := fun q ↦ w.weight q ≠ z.weight q) ha
  have h' := h p
  unfold tail at h'
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ p),
    ← Finset.add_sum_erase _ (fun q ↦ if p ≤ q then z.weight q else 0) (Finset.mem_univ p),
    ite_eq_left (le_refl p), ite_eq_left (le_refl p)] at h'
  apply hp.1
  apply add_right_cancel (b := ∑ q ∈ Finset.univ.erase p,
    if p ≤ q then w.weight q else 0)
  rw [h']
  refine congrArg (z.weight p + ·) (Finset.sum_congr rfl fun q hq ↦ ?_)
  split
  · rename_i hpq
    exact (Classical.byContradiction fun hne ↦
      (Finset.mem_erase.mp hq).1 (le_antisymm (hp.2 hne hpq) hpq)).symm
  · rfl

include href hne in
theorem mass_injective : Function.Injective (mass has) := by
  intro w z hw
  apply tail_inj
  intro p
  obtain ⟨i, hi, hwi⟩ := attain has href hne w p
  obtain ⟨j, hj, hzj⟩ := attain has href hne z p
  exact le_antisymm ((tail_le has href w hj).trans_eq ((congrFun hw j).trans hzj.symm))
    ((tail_le has href z hi).trans_eq ((congrFun hw.symm i).trans hwi.symm))

end TopologyByExample.CWTube.Layers
