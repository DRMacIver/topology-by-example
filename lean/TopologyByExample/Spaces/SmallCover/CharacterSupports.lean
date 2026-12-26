/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Ring.Int.Units
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Data.Finset.Powerset

/-!
# Determining a character by a small set of coordinates

For a diagonal action by signs, the product of the signs in any set of coordinates
defines a character. Suppose that for every vertex outside a set of distinguished
coordinates there is a sign change moving only that vertex and some distinguished
coordinates. Then supports of trivial characters are determined by their intersections
with the distinguished set. To classify the characters that survive a quotient one
can therefore check a short explicit list on this set alone.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CubeManifold

variable {V : Type*} [DecidableEq V]

private theorem word_pairing (s w : Finset V) :
    (∏ v ∈ s, if v ∈ w then (-1 : ℤˣ) else 1) =
      ∏ v ∈ w, if v ∈ s then (-1 : ℤˣ) else 1 := by
  rw [← Finset.prod_filter, ← Finset.prod_filter]
  exact Finset.prod_congr (by ext v; simp only [Finset.mem_filter, and_comm]) fun _ _ ↦ rfl

/-- Check a table of supports on a distinguished set of coordinates. Either some word
detects the character, or its support belongs to the table. -/
theorem detect_or_mem (B : Finset V) (words table : List (Finset V))
    (pivots : ∀ v, v ∉ B → ∃ w ∈ words, v ∈ w ∧ w.erase v ⊆ B)
    (cover : B.powerset ⊆ (table.map fun t ↦ t ∩ B).toFinset)
    (ann : table.all (fun t ↦ words.all fun w ↦ (w ∩ t).card % 2 == 0) = true)
    (s : Finset V) :
    (∃ w ∈ words, (∏ v ∈ s, if v ∈ w then (-1 : ℤˣ) else 1) = -1) ∨ s ∈ table := by
  refine or_iff_not_imp_left.mpr fun h ↦ ?_
  obtain ⟨t, ht, he⟩ := List.mem_map.mp (List.mem_toFinset.mp
    (cover (Finset.mem_powerset.mpr (Finset.inter_subset_right (s₁ := s)))))
  have agree (v : V) (hv : v ∈ B) : v ∈ t ↔ v ∈ s := by
    simpa only [Finset.mem_inter, hv, and_true] using
      (show v ∈ t ∩ B ↔ v ∈ s ∩ B from he ▸ Iff.rfl)
  suffices t = s by rwa [← this]
  ext v
  by_cases hv : v ∈ B
  · exact agree v hv
  obtain ⟨w, hw, hvw, hB⟩ := pivots v hv
  have hp : (∏ u ∈ w, if u ∈ s then (-1 : ℤˣ) else 1) = 1 := by
    rw [word_pairing]
    exact (Int.units_eq_one_or _).resolve_right fun e ↦ h ⟨w, hw, e⟩
  have eq : (∏ u ∈ w, if u ∈ t then (-1 : ℤˣ) else 1) =
      ∏ u ∈ w, if u ∈ s then (-1 : ℤˣ) else 1 := by
    rw [hp, ← Finset.prod_filter, Finset.prod_const]
    rw [show {u ∈ w | u ∈ t} = w ∩ t by
      ext u; simp only [Finset.mem_filter, Finset.mem_inter]]
    simp only [List.all_eq_true, beq_iff_eq] at ann
    exact (Nat.even_iff.mpr (ann t ht w hw)).neg_one_pow
  rw [← Finset.mul_prod_erase w _ hvw, ← Finset.mul_prod_erase w
    (fun u ↦ if u ∈ s then (-1 : ℤˣ) else 1) hvw] at eq
  have hrest : (∏ u ∈ w.erase v, if u ∈ t then (-1 : ℤˣ) else 1) =
      ∏ u ∈ w.erase v, if u ∈ s then (-1 : ℤˣ) else 1 :=
    Finset.prod_congr rfl fun u hu ↦ if_congr (agree u (hB hu)) rfl rfl
  rw [hrest] at eq
  have hv' := mul_right_cancel eq
  have hn : (-1 : ℤˣ) ≠ 1 := by decide
  constructor
  · intro ht'
    by_contra hs
    rw [ite_eq_left ht', ite_eq_right hs] at hv'
    exact hn hv'
  · intro hs
    by_contra ht'
    rw [ite_eq_right ht', ite_eq_left hs] at hv'
    exact hn hv'.symm

end TopologyByExample.CubeManifold
