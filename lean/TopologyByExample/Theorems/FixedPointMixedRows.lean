/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointLinearRow
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Generic projections for successive changes of coordinates

Write the two entries of a vector as x and y. Choose small linear rows d
so that at each stage of adding y to x + d x coordinate by coordinate,
the projection omitting the coordinate being changed determines x.
It suffices that the differences under consideration lie in countably
many subspaces of dimension strictly below the ambient dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Module

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ}
local notation "I" => Fin m
local notation "V" => (Fin m → ℝ)
local notation "Row" => (V →L[ℝ] ℝ)
local notation "SM" => Submodule ℝ (V × V)

/-- A single coordinate at the stage of adding the second component
in all positions strictly below the given index. -/
@[expose] def mixedRow (i j : I) (d : Row) (v : V × V) : ℝ :=
  v.1 j + d v.1 + if j < i then v.2 j else 0

private def sliced (M : SM) (i : I) (S : Finset I) (d : I → Row) : SM where
  carrier := {v | v ∈ M ∧ ∀ j ∈ S, j ≠ i → mixedRow i j (d j) v = 0}
  zero_mem' := ⟨M.zero_mem, by simp [mixedRow]⟩
  add_mem' {v w} hv hw := by
    refine ⟨M.add_mem hv.1 hw.1, fun j hj hji ↦ ?_⟩
    have h := hv.2 j hj hji
    have h' := hw.2 j hj hji
    simp only [mixedRow, Prod.fst_add, Prod.snd_add, Pi.add_apply, map_add] at *
    split_ifs at * <;> linarith
  smul_mem' a v hv := by
    refine ⟨M.smul_mem a hv.1, fun j hj hji ↦ ?_⟩
    have h := congrArg (a * ·) (hv.2 j hj hji)
    simp only [mixedRow, Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, map_smul,
      smul_eq_mul] at *
    split_ifs at * <;> linarith

private theorem sliced_le (M : SM) (i : I) (S : Finset I) (d : I → Row)
    {j : I} (hj : j ∉ S) (r : Row) :
    sliced M i (insert j S) (Function.update d j r) ≤ sliced M i S d := by
  intro v hv
  refine ⟨hv.1, fun k hk hki ↦ ?_⟩
  have hkj : k ≠ j := by rintro rfl; exact hj hk
  simpa only [Function.update_of_ne hkj] using hv.2 k (Finset.mem_insert_of_mem hk) hki

private theorem choose_row {T : Set SM} (ht : T.Countable) (S : Finset I)
    (d : I → Row) {j : I} (hj : j ∉ S) {η : ℝ} (hη : 0 < η) :
    ∃ r : Row, ‖r‖ < η ∧ ∀ M ∈ T, ∀ i, j ≠ i → ∀ v ∈ sliced M i S d, v.1 ≠ 0 →
      sliced M i (insert j S) (Function.update d j r) < sliced M i S d := by
  let := ht.to_subtype
  let J := {p : T × I // ∃ v ∈ sliced p.1 p.2 S d, v.1 ≠ 0}
  choose w hw hw' using fun p : J ↦ p.property
  let a (p : J) := -(w p).1 j - if j < p.val.2 then (w p).2 j else 0
  obtain ⟨r, hr, he⟩ := exists_small_row (fun p ↦ (w p).1) a hw' hη
  refine ⟨r, hr, fun M hM i hji v hv hv' ↦
    lt_of_le_not_ge (sliced_le M i S d hj r) fun h ↦ ?_⟩
  let p : J := ⟨(⟨M, hM⟩, i), v, hv, hv'⟩
  have hz := (h (hw p)).2 j (Finset.mem_insert_self _ _) hji
  rw [Function.update_self, mixedRow] at hz
  apply he p
  change r (w p).1 = -(w p).1 j - if j < i then (w p).2 j else 0
  linarith

private theorem choose_rows {T : Set SM} (ht : T.Countable) (S : Finset I)
    {η : ℝ} (hη : 0 < η) :
    ∃ d : I → Row, (∀ i, ‖d i‖ < η) ∧
      ∀ M ∈ T, ∀ i, ∀ v ∈ sliced M i S d, v.1 ≠ 0 →
        finrank ℝ (sliced M i S d) + (S.erase i).card ≤ finrank ℝ M := by
  induction S using Finset.induction_on with
  | empty =>
    refine ⟨fun _ ↦ 0, fun _ ↦ by simpa using hη, fun M _ i _ _ _ ↦ ?_⟩
    rw [Finset.erase_empty, Finset.card_empty, add_zero]
    exact Submodule.finrank_mono fun _ hv ↦ hv.1
  | @insert j S hj ih =>
    obtain ⟨d, hd, hd'⟩ := ih
    obtain ⟨r, hr, hr'⟩ := choose_row ht S d hj hη
    refine ⟨Function.update d j r, fun i ↦ ?_, fun M hM i v hv hv' ↦ ?_⟩
    · by_cases h : i = j
      · rwa [h, Function.update_self]
      rw [Function.update_of_ne h]
      exact hd i
    have hle := sliced_le M i S d hj r
    have hb := hd' M hM i v (hle hv) hv'
    by_cases h : j = i
    · subst i
      rw [Finset.erase_insert_eq_erase]
      exact le_trans (Nat.add_le_add_right (Submodule.finrank_mono hle) _) hb
    have hlt := Submodule.finrank_lt_finrank_of_lt (hr' M hM i h v (hle hv) hv')
    rw [Finset.erase_insert_of_ne h, Finset.card_insert_of_notMem
      (fun hh ↦ hj (Finset.mem_of_mem_erase hh))]
    omega

/-- Prescribe arbitrarily small rows in all coordinates, keeping each
successive projection injective on the first components of the given
differences. -/
theorem exists_mixed_rows {T : Set SM} (ht : T.Countable)
    (hdim : ∀ M ∈ T, finrank ℝ M < m) {η : ℝ} (hη : 0 < η) :
    ∃ d : I → Row, (∀ i, ‖d i‖ < η) ∧
      ∀ M ∈ T, ∀ i, ∀ v ∈ M, (∀ j, j ≠ i → mixedRow i j (d j) v = 0) → v.1 = 0 := by
  obtain ⟨d, hd, h⟩ := choose_rows ht Finset.univ hη
  refine ⟨d, hd, fun M hM i v hv hz ↦ ?_⟩
  have hw : v ∈ sliced M i Finset.univ d := ⟨hv, fun j _ ↦ hz j⟩
  by_contra hn
  have hb := h M hM i v hw hn
  have hp : 0 < finrank ℝ (sliced M i Finset.univ d) :=
    finrank_pos_iff_exists_ne_zero.mpr
      ⟨⟨v, hw⟩, fun hv' ↦ hn (congrArg (fun x ↦ x.val.1) hv')⟩
  rw [Finset.card_erase_of_mem (Finset.mem_univ _), Finset.card_univ, Fintype.card_fin] at hb
  have := hdim M hM
  omega

end TopologyByExample.FixedPointIndex
