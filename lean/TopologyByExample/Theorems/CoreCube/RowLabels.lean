/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Spine

/-!
# Reading the branch heights from the specialization order

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

open CoreBase

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

variable (H : ChainData A S T) (e : Space A S T ≃ₜ Space A S T)

include H

theorem spine_index_le {r s : A.Index} {n m : ℕ}
    (h : e (row r (some n)) = row s (some m)) : n ≤ m := by
  induction n generalizing s m with
  | zero => exact Nat.zero_le _
  | succ n ih =>
    obtain ⟨t, k, hk⟩ := spine_image H e r n
    have hg : (row r (some n) : Space A S T) ⤳ row r (some (n + 1)) :=
      row_specializes.mpr (Nat.le_succ n)
    have h' := hg.map e.continuous
    rw [h, hk] at h'
    obtain ⟨j, he, _⟩ := above_row h'
    have ht := (row.inj he).1
    subst t
    have hkm : k ≤ m := row_specializes.mp h'
    have hne : k ≠ m := by
      rintro rfl
      have := e.injective (hk.trans h.symm)
      simp at this
    exact Nat.succ_le_of_lt (lt_of_le_of_lt (ih hk) (lt_of_le_of_ne hkm hne))

theorem spine_index {r s : A.Index} {n m : ℕ}
    (h : e (row r (some n)) = row s (some m)) : n = m :=
  le_antisymm (spine_index_le H e h)
    (spine_index_le H e.symm ((e.symm_apply_eq).mpr h.symm))

/-- The image of the bottom point determines the image of the whole spine. -/
theorem spine_label {r s : A.Index} (h : e (row r (some 0)) = row s (some 0)) (n : ℕ) :
    e (row r (some n)) = row s (some n) := by
  obtain ⟨t, m, hm⟩ := spine_image H e r n
  have hn := spine_index H e hm
  subst m
  have hg : (row r (some 0) : Space A S T) ⤳ row r (some n) :=
    row_specializes.mpr (Nat.zero_le _)
  have h' := hg.map e.continuous
  rw [h, hm] at h'
  obtain ⟨_, he, _⟩ := above_row h'
  rwa [(row.inj he).1] at hm

omit H in
theorem leaf_label {r s : A.Index} (h : e (row r (some 0)) = row s (some 0)) :
    e (row r none) = row s none := by
  have hg : (row r (some 0) : Space A S T) ⤳ row r none :=
    row_specializes.mpr (Nat.zero_le _)
  have h' := hg.map e.continuous
  rw [h] at h'
  obtain ⟨j, hj, _⟩ := above_row h'
  cases j with
  | none => exact hj
  | some m =>
    have hl : Live (e (row r none)) := hj.symm ▸ row_live _ _
    exact (leaf_not_live _ ((live_iff e _).mp hl)).elim

theorem code_le {r s : A.Index} (h : e (row r (some 0)) = row s (some 0)) :
    A.code r ≤ A.code s := by
  have hg : (row r (some (A.code r)) : Space A S T) ⤳ row r none :=
    row_specializes.mpr le_rfl
  have h' := hg.map e.continuous
  rw [spine_label H e h, leaf_label e h] at h'
  exact row_specializes.mp h'

theorem row_fixed (r : A.Index) (i : Option ℕ) : e (row r i) = row r i := by
  obtain ⟨s, m, h⟩ := spine_image H e r 0
  have hm := spine_index H e h
  subst m
  have h' : e.symm (row s (some 0)) = row r (some 0) := e.symm_apply_eq.mpr h.symm
  have he := A.code.injective (le_antisymm (code_le H e h) (code_le H e.symm h'))
  subst s
  cases i with
  | some n => exact spine_label H e h n
  | none => exact leaf_label e h

end Space

end TopologyByExample.CoreCube
